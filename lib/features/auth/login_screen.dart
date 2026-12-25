import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import 'auth_widgets.dart';
import 'other_sign_ins.dart';
import 'session.dart';
import 'two_factor_step.dart';

/// Sign in with email or mobile number and password (POST /v1/auth/login, client android/ios).
/// "Log in with OTP instead" opens [LoginCodeScreen] (/auth/login/otp).
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key, this.from});

  /// Where to go after signing in (a protected route that sent the person here).
  final String? from;

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _identifier = TextEditingController();
  final _password = TextEditingController();
  var _busy = false;
  ApiException? _error;

  /// Set when the account has an authenticator app: the second step is showing.
  String? _challenge;

  @override
  void dispose() {
    _identifier.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _error = null);
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      final step = await ref.read(sessionProvider.notifier).login(identifier: _identifier.text, password: _password.text);
      if (!mounted) return;
      if (step.challenge != null) return setState(() => _challenge = step.challenge);
      _signedIn(step.restored);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _signedIn(bool restored) {
    if (restored) showMessage(context, context.l10n.authRestored);
    context.go(safeNext(widget.from));
  }

  @override
  Widget build(BuildContext context) {
    if (_challenge != null) {
      // back to the first step keeps what was typed; the password is asked again for a fresh challenge
      return TwoFactorStep(
        challenge: _challenge!,
        onDone: _signedIn,
        onRestart: () => setState(() {
          _challenge = null;
          _password.clear();
        }),
      );
    }
    final v = ref.watch(validatorsProvider);
    final settings = ref.watch(settingsProvider);
    final example = settings.phoneExample;
    // field messages go under their box; the rest at the top
    final top = _error == null || _error!.fieldErrors.keys.any((k) => k == 'identifier' || k == 'password') ? null : _error!.formMessage;

    return AuthScaffold(
      share: 0.28, // so "New here?" shows on a small phone too
      children: [
        AuthHeading(context.l10n.authWelcomeBack, context.l10n.authLoginPitch),
        if (widget.from != null) ...[
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(color: context.qj.marigold50, borderRadius: BorderRadius.circular(QjRadius.md)),
            child: Row(
              children: [
                QjIcon(QjIcons.lock, size: 18, color: context.qj.ink),
                const SizedBox(width: 10),
                Expanded(child: Text(context.l10n.authSignInToContinue)),
              ],
            ),
          ),
        ],
        FormErrorBanner(top),
        Form(
          key: _form,
          child: AutofillGroup(
            child: Column(
              children: [
                TextFormField(
                  controller: _identifier,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email, AutofillHints.telephoneNumber],
                  textInputAction: TextInputAction.next,
                  validator: v.identifier,
                  decoration: InputDecoration(
                    labelText: context.l10n.authIdentifierLabel,
                    hintText: context.l10n.authIdentifierHint(example),
                    errorText: _error?.fieldError('identifier'),
                    prefixIcon: const Padding(padding: EdgeInsets.all(12), child: QjIcon(QjIcons.user, size: 18)),
                  ),
                ),
                const SizedBox(height: 16),
                PasswordField(
                  controller: _password,
                  label: context.l10n.accountPassword,
                  validator: v.loginPassword,
                  errorText: _error?.fieldError('password'),
                  onSubmitted: _submit,
                ),
              ],
            ),
          ),
        ),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton(onPressed: () => context.push('/auth/forgot-password'), child: Text(context.l10n.authForgotLink)),
        ),
        const SizedBox(height: 8),
        BusyButton(label: context.l10n.commonLogIn, busyLabel: context.l10n.authLoggingIn, busy: _busy, onPressed: _submit),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () => context.push(Uri(path: '/auth/login/otp', queryParameters: {'from': ?widget.from}).toString()),
          icon: QjIcon(settings.smsCodes ? QjIcons.phone : QjIcons.mail, size: 18),
          label: Text(context.l10n.authLoginWithOtp),
        ),
        OtherSignIns(from: widget.from),
        const SizedBox(height: 20),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(context.l10n.authNewHere, style: context.text.bodyMedium),
            TextButton(
              onPressed: () => context.pushReplacement(Uri(path: '/auth/register', queryParameters: {'from': ?widget.from}).toString()),
              child: Text(context.l10n.authCreateFreeAccount),
            ),
          ],
        ),
      ],
    );
  }
}

/// Only our own paths are followed after sign-in, never a full URL from a link.
String safeNext(String? from) => from != null && from.startsWith('/') && !from.startsWith('//') ? from : '/';
