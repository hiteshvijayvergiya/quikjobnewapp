import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../../core/validation/validators.dart';
import 'auth_widgets.dart';
import 'session.dart';

/// Icon per account type: drawing only, names come from the AccountType enum.
const accountTypeIcons = {
  'seeker': QjIcons.brief,
  'employer': QjIcons.users,
  'local': QjIcons.hand,
  'seller': QjIcons.tag,
  'buyer': QjIcons.home,
  'dealer': QjIcons.key,
  'builder': QjIcons.building,
  'cardealer': QjIcons.car,
  'services': QjIcons.wrench,
};

/// Sign-up wizard (prototype #/signup): account type first, then the account details.
class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key, this.from, this.accountType});
  final String? from;

  /// Preselected type from a link (/auth/register?as=employer).
  final String? accountType;

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  String? _type;
  var _step = 0;
  var _busy = false;
  ApiException? _error;

  @override
  void initState() {
    super.initState();
    _type = widget.accountType;
    if (_type != null) _step = 1;
  }

  @override
  void dispose() {
    for (final c in [_name, _email, _phone, _password]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _error = null);
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(sessionProvider.notifier)
          .signup(accountType: _type!, name: _name.text.trim(), email: _email.text.trim(), phone: _phone.text.trim(), password: _password.text);
      if (!mounted) return;
      // verify the contact just given; the code screen lets the person skip
      final purpose = ref.read(settingsProvider).smsCodes && _phone.text.trim().isNotEmpty ? 'verify_phone' : 'verify_email';
      context.go(Uri(path: '/auth/verify-otp', queryParameters: {'purpose': purpose, 'next': widget.from ?? '/'}).toString());
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e;
        if (e.fieldError('accountType') != null) _step = 0;
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    if (!settings.signupOpen) {
      return AuthScaffold(
        children: [EmptyState(icon: QjIcons.lock, title: context.l10n.authSignupPaused, message: context.l10n.authSignupPausedBody)],
      );
    }
    return AuthScaffold(
      onBack: _step == 1 ? () => setState(() => _step = 0) : null,
      children: [
        _Progress(step: _step),
        const SizedBox(height: 16),
        if (_step == 0) ..._typeStep() else ..._detailsStep(),
      ],
    );
  }

  List<Widget> _typeStep() {
    final options = ref.watch(enumsProvider).options(Enums.accountType);
    return [
      AuthHeading(context.l10n.authSignupTitle, context.l10n.authSignupBody),
      if (_error?.fieldError('accountType') case final msg?) FormErrorBanner(msg),
      GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.35,
        children: [
          for (final o in options)
            _TypeCard(
              label: o.label,
              icon: accountTypeIcons[o.value] ?? QjIcons.user,
              selected: _type == o.value,
              onTap: () => setState(() {
                _type = o.value;
                _step = 1;
              }),
            ),
        ],
      ),
      const SizedBox(height: 20),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(context.l10n.authHaveAccount, style: context.text.bodyMedium),
          TextButton(onPressed: () => context.pushReplacement('/auth/login'), child: Text(context.l10n.commonLogIn)),
        ],
      ),
    ];
  }

  List<Widget> _detailsStep() {
    final v = ref.watch(validatorsProvider);
    final settings = ref.watch(settingsProvider);
    final enums = ref.watch(enumsProvider);
    final fieldKeys = {'name', 'email', 'phone', 'password', 'accountType'};
    final top = _error == null || _error!.fieldErrors.keys.any(fieldKeys.contains) ? null : _error!.formMessage;
    String? either(String? value, String? Function(String?) check, TextEditingController other) {
      // email or mobile number: at least one, and any one given must be valid
      if ((value ?? '').trim().isEmpty) return other.text.trim().isEmpty ? context.l10n.valIdentifierEmpty : null;
      return check(value);
    }

    return [
      AuthHeading(context.l10n.authFewDetails, context.l10n.authSigningUpAs(enums.label(Enums.accountType, _type))),
      FormErrorBanner(top),
      Form(
        key: _form,
        child: AutofillGroup(
          child: Column(
            children: [
              TextFormField(
                controller: _name,
                textCapitalization: TextCapitalization.words,
                autofillHints: const [AutofillHints.name],
                textInputAction: TextInputAction.next,
                validator: v.name,
                decoration: InputDecoration(labelText: context.l10n.authYourName, errorText: _error?.fieldError('name')),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _phone,
                keyboardType: TextInputType.phone,
                autofillHints: const [AutofillHints.telephoneNumber],
                textInputAction: TextInputAction.next,
                // codes go by email only: the number is optional and the email is not
                validator: (s) => settings.smsCodes ? either(s, v.phone, _email) : ((s ?? '').trim().isEmpty ? null : v.phone(s)),
                decoration: InputDecoration(
                  labelText: context.l10n.authMobileNumber,
                  hintText: settings.phoneExample,
                  prefixText: '+${settings.phoneCountryCode} ',
                  errorText: _error?.fieldError('phone'),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                autofillHints: const [AutofillHints.email],
                textInputAction: TextInputAction.next,
                validator: (s) => settings.smsCodes ? either(s, Validators.email, _phone) : Validators.email(s),
                decoration: InputDecoration(labelText: context.l10n.authEmail, hintText: 'you@example.com', errorText: _error?.fieldError('email')),
              ),
              const SizedBox(height: 16),
              PasswordField(
                controller: _password,
                label: context.l10n.accountPassword,
                newPassword: true,
                validator: v.newPassword,
                errorText: _error?.fieldError('password'),
                onSubmitted: _submit,
              ),
              const SizedBox(height: 6),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(context.l10n.valPasswordMin(settings.passwordMin), style: context.text.bodySmall),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 24),
      BusyButton(label: context.l10n.commonCreateAccount, busyLabel: context.l10n.authCreatingAccount, busy: _busy, onPressed: _submit),
    ];
  }
}

class _Progress extends StatelessWidget {
  const _Progress({required this.step});
  final int step;

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.l10n.authStepOf(step + 1, 2),
    child: Row(
      children: [
        for (var i = 0; i < 2; i++) ...[
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              height: 4,
              decoration: BoxDecoration(color: i <= step ? context.qj.cobalt : context.qj.line, borderRadius: BorderRadius.circular(QjRadius.pill)),
            ),
          ),
          if (i == 0) const SizedBox(width: 6),
        ],
      ],
    ),
  );
}

class _TypeCard extends StatelessWidget {
  const _TypeCard({required this.label, required this.icon, required this.selected, required this.onTap});
  final String label, icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? c.cobalt50 : c.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(QjRadius.lg),
          side: BorderSide(color: selected ? c.cobalt : c.line, width: 1.5),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(QjRadius.lg),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: selected ? c.cobalt : c.cobalt50, borderRadius: BorderRadius.circular(QjRadius.sm)),
                  child: QjIcon(icon, size: 20, color: selected ? Colors.white : c.cobalt),
                ),
                const Spacer(),
                Text(label, style: context.text.titleSmall, maxLines: 2, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
