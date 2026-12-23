import 'dart:async';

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
import 'session.dart';

/// Ask for a password reset link (POST /v1/auth/password/forgot). The answer is the same whether or not an
/// account exists, so the screen only says "check your messages". The link opens on the web (/auth/reset-password).
class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _form = GlobalKey<FormState>();
  final _contact = TextEditingController();

  /// The server's neutral message once a link was asked for.
  String? _sent;
  Timer? _timer;
  var _wait = 0;
  var _busy = false;
  ApiException? _error;

  @override
  void dispose() {
    _timer?.cancel();
    _contact.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() => _error = null);
    if (_sent == null && !_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      final res = (await ref.read(apiProvider).post('/v1/auth/password/forgot', contactBody(_contact.text, ref.read(validatorsProvider)))).map;
      if (!mounted) return;
      setState(() => _sent = res.strOr('message') ?? '');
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

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final sms = settings.smsCodes;
    final fieldError = _error?.fieldError('email') ?? _error?.fieldError('phone');
    final top = _error == null || fieldError != null ? null : _error!.formMessage;

    if (_sent != null) {
      return AuthScaffold(
        children: [
          Container(
            width: 56,
            height: 56,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: context.qj.cobalt50, borderRadius: BorderRadius.circular(QjRadius.md)),
            child: QjIcon(QjIcons.mail, size: 26, color: context.qj.cobalt),
          ),
          const SizedBox(height: 16),
          AuthHeading(context.l10n.authCheckMessages, _sent!.isEmpty ? context.l10n.authResetOnWay : _sent!),
          Text(context.l10n.authOpenResetLink, style: context.text.bodyMedium),
          const SizedBox(height: 24),
          FormErrorBanner(top),
          FilledButton(onPressed: () => context.go('/auth/login'), child: Text(context.l10n.authBackToLogin)),
          const SizedBox(height: 12),
          Center(
            child: _wait > 0
                ? Text(context.l10n.authSendAgainIn(_wait), style: context.text.bodySmall)
                : TextButton(onPressed: _busy ? null : _send, child: Text(context.l10n.authSendAgain)),
          ),
        ],
      );
    }

    return AuthScaffold(
      children: [
        AuthHeading(context.l10n.authForgotTitle, sms ? context.l10n.authForgotBody : context.l10n.authForgotBodyEmail),
        FormErrorBanner(top),
        Form(
          key: _form,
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
        BusyButton(label: context.l10n.authSendResetLink, busyLabel: context.l10n.chatSending, busy: _busy, onPressed: _send),
      ],
    );
  }
}
