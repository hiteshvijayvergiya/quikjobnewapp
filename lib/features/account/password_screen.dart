import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../auth/auth_widgets.dart';
import '../auth/session.dart';
import 'account_repository.dart';
import 'account_widgets.dart';
import '../../l10n/l10n.dart';

/// "Type it again" and "different from the current one" (passwordChangeSchema's refine), with the web's words.
String? passwordAgainError(String newPassword, String again) =>
    again == newPassword ? null : (again.isEmpty ? appL10n.accPasswordAgainEmpty : appL10n.accPasswordMismatch);

/// The current password is only checked for being there (older ones may not meet today's rules), with the API's words.
String? currentPasswordError(String? v, int max) {
  final p = v ?? '';
  if (p.isEmpty) return appL10n.accCurrentPasswordEmpty;
  return p.length > max ? appL10n.accCurrentPasswordWrong : null;
}

/// /account/password: change the password, or set the first one. The API checks the current one and signs out
/// every other device (web PasswordForm).
class PasswordScreen extends ConsumerWidget {
  const PasswordScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    return AccountPage(
      title: profile.value?.hasPassword == false ? context.l10n.accSetPassword : context.l10n.accChangePassword,
      icon: 'password',
      body: KeepData(
        value: profile,
        onRetry: () => ref.invalidate(profileProvider),
        data: (p) => _PasswordForm(hasPassword: p.hasPassword, changedAt: p.passwordChangedAt),
      ),
    );
  }
}

class _PasswordForm extends ConsumerStatefulWidget {
  const _PasswordForm({required this.hasPassword, this.changedAt});
  final bool hasPassword;
  final DateTime? changedAt;

  @override
  ConsumerState<_PasswordForm> createState() => _PasswordFormState();
}

class _PasswordFormState extends ConsumerState<_PasswordForm> {
  final _form = GlobalKey<FormState>();
  final _current = TextEditingController();
  final _new = TextEditingController();
  final _again = TextEditingController();
  var _busy = false;
  ApiException? _error;

  /// Other devices signed out, once the change went through.
  int? _ended;

  /// Whether the account had a password when this form opened (the form asks for the current one only then).
  late final _had = widget.hasPassword;

  @override
  void initState() {
    super.initState();
    _new.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _current.dispose();
    _new.dispose();
    _again.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _error = null);
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      final ended = await ref.read(accountRepositoryProvider).changePassword(currentPassword: _had ? _current.text : null, newPassword: _new.text);
      ref.invalidate(profileProvider);
      await ref.read(sessionProvider.notifier).refresh();
      if (mounted) setState(() => _ended = ended);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_ended != null) return _done(context, _ended!);
    final v = ref.watch(validatorsProvider);
    final min = ref.watch(settingsProvider).passwordMin;
    final value = _new.text;
    final top = _error == null || _error!.fieldError('currentPassword') != null || _error!.fieldError('newPassword') != null
        ? null
        : _error!.formMessage;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        PageIntro(
          [
            if (widget.changedAt != null) context.l10n.accPasswordLastChanged(Fmt.ago(widget.changedAt)),
            _had ? context.l10n.accPasswordIntroChange : context.l10n.accPasswordIntroSet,
          ].join(' '),
        ),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _form,
              child: AutofillGroup(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    FormErrorBanner(top),
                    if (_had) ...[
                      PasswordField(
                        controller: _current,
                        label: context.l10n.accCurrentPassword,
                        validator: (s) => currentPasswordError(s, ref.read(settingsProvider).passwordMax),
                        errorText: _error?.fieldError('currentPassword'),
                      ),
                      const SizedBox(height: 16),
                    ],
                    PasswordField(
                      controller: _new,
                      label: context.l10n.accNewPassword,
                      newPassword: true,
                      validator: (s) => v.newPassword(s) ?? (_had && s == _current.text ? context.l10n.accPasswordMustDiffer : null),
                      errorText: _error?.fieldError('newPassword'),
                    ),
                    const SizedBox(height: 16),
                    PasswordField(
                      controller: _again,
                      label: context.l10n.accTypeItAgain,
                      newPassword: true,
                      validator: (s) => passwordAgainError(_new.text, s ?? ''),
                      onSubmitted: _submit,
                    ),
                    if (_had)
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: TextButton(onPressed: () => context.push('/auth/forgot-password'), child: Text(context.l10n.accForgotCurrentPassword)),
                      ),
                    const SizedBox(height: 12),
                    BusyButton(
                      label: _had ? context.l10n.accUpdatePassword : context.l10n.accSetPasswordButton,
                      busyLabel: context.l10n.accChecking,
                      busy: _busy,
                      onPressed: _submit,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    QjIcon(QjIcons.shield, size: 18, color: context.qj.cobalt),
                    const SizedBox(width: 8),
                    Text(context.l10n.accStrongPasswordHas, style: context.text.titleSmall),
                  ],
                ),
                const SizedBox(height: 8),
                _Rule(context.l10n.accRuleMinChars(min), value.length >= min),
                _Rule(context.l10n.accRuleNumber, RegExp(r'\d').hasMatch(value)),
                _Rule(context.l10n.accRuleSymbol, RegExp('[^A-Za-z0-9]').hasMatch(value)),
                const SizedBox(height: 8),
                Text(context.l10n.accPasswordTip, style: context.text.bodySmall),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _done(BuildContext context, int ended) => ListView(
    padding: const EdgeInsets.fromLTRB(16, 24, 16, 32),
    children: [
      EmptyState(
        icon: QjIcons.checkCircle,
        title: context.l10n.accPasswordChanged,
        message: [context.l10n.accPasswordChangedBody, if (ended > 0) context.l10n.accLoggedOutOthers(ended)].join(' '),
        action: OutlinedButton(onPressed: () => context.push('/account/sessions'), child: Text(context.l10n.accSeeWhereLoggedIn)),
      ),
    ],
  );
}

class _Rule extends StatelessWidget {
  const _Rule(this.label, this.ok);
  final String label;
  final bool ok;

  @override
  Widget build(BuildContext context) => Semantics(
    label: ok ? context.l10n.accRuleDone(label) : context.l10n.accRuleNotYet(label),
    excludeSemantics: true,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          QjIcon(QjIcons.check, size: 16, color: ok ? context.qj.mint : context.qj.ink3),
          const SizedBox(width: 8),
          Text(label, style: context.text.bodyMedium?.copyWith(color: ok ? context.qj.ink : context.qj.ink3)),
        ],
      ),
    ),
  );
}
