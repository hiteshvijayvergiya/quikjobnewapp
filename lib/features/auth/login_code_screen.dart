import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/json.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import 'auth_widgets.dart';
import 'login_screen.dart';
import 'session.dart';
import 'two_factor_step.dart';

/// Sign in without a password (web: the login page's "Log in with OTP instead"): enter an email or mobile number,
/// then the code sent to it. POST /v1/auth/login/otp/request, then /v1/auth/login/otp/verify.
class LoginCodeScreen extends ConsumerStatefulWidget {
  const LoginCodeScreen({super.key, this.from});

  /// Where to go after signing in.
  final String? from;

  @override
  ConsumerState<LoginCodeScreen> createState() => _LoginCodeScreenState();
}

class _LoginCodeScreenState extends ConsumerState<LoginCodeScreen> {
  final _contactForm = GlobalKey<FormState>();
  final _codeForm = GlobalKey<FormState>();
  final _contact = TextEditingController();
  final _code = TextEditingController();

  /// The contact the code went to; null while on the first step.
  Json? _sentTo;
  Timer? _timer;
  var _wait = 0;
  var _busy = false;
  ApiException? _error;

  /// Set when the account has an authenticator app: the second step is showing.
  String? _challenge;

  @override
  void dispose() {
    _timer?.cancel();
    _contact.dispose();
    _code.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() => _error = null);
    if (_sentTo == null && !_contactForm.currentState!.validate()) return;
    final contact = _sentTo ?? contactBody(_contact.text, ref.read(validatorsProvider));
    setState(() => _busy = true);
    try {
      final res = (await ref.read(apiProvider).post('/v1/auth/login/otp/request', contact)).map;
      if (!mounted) return;
      setState(() => _sentTo = contact);
      _startTimer(res.intOr('resendAfterSec') ?? ref.read(settingsProvider).otpResendSec);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _startTimer(int seconds) {
    _timer?.cancel();
    setState(() => _wait = seconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return t.cancel();
      setState(() => _wait--);
      if (_wait <= 0) t.cancel();
    });
  }

  Future<void> _verify() async {
    setState(() => _error = null);
    if (!_codeForm.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      final step = await ref.read(sessionProvider.notifier).loginWithCode(contact: _sentTo!, code: _code.text);
      if (!mounted) return;
      if (step.challenge != null) return setState(() => _challenge = step.challenge);
      _signedIn(step.restored);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Back to the first step to fix a mistyped contact.
  void _change() => setState(() {
    _timer?.cancel();
    _sentTo = null;
    _wait = 0;
    _error = null;
    _challenge = null;
    _code.clear();
  });

  void _signedIn(bool restored) {
    if (restored) showMessage(context, context.l10n.authRestored);
    context.go(safeNext(widget.from));
  }

  @override
  Widget build(BuildContext context) {
    if (_challenge != null) return TwoFactorStep(challenge: _challenge!, onDone: _signedIn, onRestart: _change);
    return _sentTo == null ? _contactStep() : _codeStep();
  }

  Widget _contactStep() {
    final settings = ref.watch(settingsProvider);
    final sms = settings.smsCodes;
    final fieldError = _error?.fieldError('email') ?? _error?.fieldError('phone');
    return AuthScaffold(
      children: [
        AuthHeading(
          context.l10n.authCodeTitle,
          sms ? context.l10n.authCodeBody(settings.otpLength) : context.l10n.authCodeBodyEmail(settings.otpLength),
        ),
        FormErrorBanner(_error == null || fieldError != null ? null : _error!.formMessage),
        Form(
          key: _contactForm,
          child: TextFormField(
            controller: _contact,
            autofocus: true,
            keyboardType: TextInputType.emailAddress,
            autofillHints: [AutofillHints.email, if (sms) AutofillHints.telephoneNumber],
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _send(),
            validator: ref.watch(validatorsProvider).codeContact,
            decoration: InputDecoration(
              labelText: sms ? context.l10n.authIdentifierLabel : context.l10n.authEmail,
              hintText: sms ? context.l10n.authIdentifierHint(settings.phoneExample) : 'you@example.com',
              errorText: fieldError,
              prefixIcon: const Padding(padding: EdgeInsets.all(12), child: QjIcon(QjIcons.user, size: 18)),
            ),
          ),
        ),
        const SizedBox(height: 24),
        BusyButton(label: context.l10n.authSendCode, busyLabel: context.l10n.chatSending, busy: _busy, onPressed: _send),
        const SizedBox(height: 12),
        Center(
          child: TextButton(
            onPressed: () =>
                context.canPop() ? context.pop() : context.go(Uri(path: '/auth/login', queryParameters: {'from': ?widget.from}).toString()),
            child: Text(context.l10n.authLoginWithPassword),
          ),
        ),
      ],
    );
  }

  Widget _codeStep() {
    final settings = ref.watch(settingsProvider);
    final phone = _sentTo!['phone'];
    final to = phone == null ? '${_sentTo!['email']}' : '+${settings.phoneCountryCode} $phone';
    final codeError = _error?.fieldError('code');
    return AuthScaffold(
      onBack: _change,
      children: [
        AuthHeading(context.l10n.authEnterCode, context.l10n.authCodeSentTo(settings.otpLength, to)),
        FormErrorBanner(_error == null || codeError != null ? null : _error!.formMessage),
        Form(
          key: _codeForm,
          child: TextFormField(
            controller: _code,
            autofocus: true,
            keyboardType: TextInputType.number,
            autofillHints: const [AutofillHints.oneTimeCode],
            inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(settings.otpLength)],
            textAlign: TextAlign.center,
            style: context.text.headlineSmall?.copyWith(letterSpacing: 10),
            validator: ref.watch(validatorsProvider).otp,
            onChanged: (v) {
              if (v.length == settings.otpLength && !_busy) _verify();
            },
            decoration: InputDecoration(labelText: context.l10n.authCode, errorText: codeError),
          ),
        ),
        const SizedBox(height: 24),
        BusyButton(label: context.l10n.authVerifyLogin, busyLabel: context.l10n.authChecking, busy: _busy, onPressed: _verify),
        const SizedBox(height: 12),
        Center(
          child: _wait > 0
              ? Text(context.l10n.authResendIn(_wait), style: context.text.bodySmall)
              : TextButton(onPressed: _busy ? null : _send, child: Text(context.l10n.authResendCode)),
        ),
        Center(
          child: TextButton(onPressed: _change, child: Text(context.l10n.authUseDifferent)),
        ),
      ],
    );
  }
}
