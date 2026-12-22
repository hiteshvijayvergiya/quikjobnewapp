import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/json.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import 'auth_widgets.dart';
import 'session.dart';

/// Verify the account's mobile number or email with a one-time code (prototype #/otp).
/// POST /v1/auth/otp/request sends it, /v1/auth/otp/confirm checks it; both need the session.
class OtpScreen extends ConsumerStatefulWidget {
  const OtpScreen({super.key, required this.purpose, this.next});

  /// verify_phone or verify_email (VERIFY_PURPOSES in shared).
  final String purpose;
  final String? next;

  @override
  ConsumerState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen> {
  final _form = GlobalKey<FormState>();
  final _code = TextEditingController();
  Timer? _timer;
  var _wait = 0;
  var _sending = false;
  var _busy = false;
  ApiException? _error;

  bool get _phone => widget.purpose == 'verify_phone';

  @override
  void initState() {
    super.initState();
    _send();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _code.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      final res = (await ref.read(apiProvider).post('/v1/auth/otp/request', {'purpose': widget.purpose})).map;
      _startTimer(res.intOr('resendAfterSec') ?? ref.read(settingsProvider).otpResendSec);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _sending = false);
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

  Future<void> _confirm() async {
    setState(() => _error = null);
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      final me = (await ref.read(apiProvider).post('/v1/auth/otp/confirm', {'purpose': widget.purpose, 'code': _code.text.trim()})).map;
      ref.read(sessionProvider.notifier).setMe(Me.fromJson(me));
      if (!mounted) return;
      showMessage(context, _phone ? context.l10n.authPhoneVerified : context.l10n.authEmailVerified);
      _leave();
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _leave() {
    final next = widget.next;
    context.go(next != null && next.startsWith('/') && !next.startsWith('//') ? next : '/');
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final me = ref.watch(sessionProvider).value;
    final to = _phone ? (me?.phone == null ? null : '+${settings.phoneCountryCode} ${me!.phone}') : me?.email;
    final top = _error == null || _error!.fieldError('code') != null ? null : _error!.formMessage;

    return AuthScaffold(
      onBack: _leave,
      children: [
        Container(
          width: 56,
          height: 56,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: context.qj.cobalt50, borderRadius: BorderRadius.circular(QjRadius.md)),
          child: QjIcon(_phone ? QjIcons.phone : QjIcons.mail, size: 26, color: context.qj.cobalt),
        ),
        const SizedBox(height: 16),
        AuthHeading(
          ref.watch(enumsProvider).label(Enums.otpPurpose, widget.purpose),
          to == null ? context.l10n.authCodeSentToYou(settings.otpLength) : context.l10n.authCodeSentTo(settings.otpLength, to),
        ),
        FormErrorBanner(top),
        Form(
          key: _form,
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
              if (v.length == settings.otpLength && !_busy) _confirm();
            },
            decoration: InputDecoration(labelText: context.l10n.authCode, errorText: _error?.fieldError('code')),
          ),
        ),
        const SizedBox(height: 24),
        BusyButton(label: context.l10n.authVerifyContinue, busyLabel: context.l10n.authChecking, busy: _busy, onPressed: _confirm),
        const SizedBox(height: 12),
        Center(
          child: _wait > 0
              ? Text(context.l10n.authResendIn(_wait), style: context.text.bodySmall)
              : TextButton(onPressed: _sending ? null : _send, child: Text(context.l10n.authSendNewCode)),
        ),
        Center(
          child: TextButton(onPressed: _leave, child: Text(context.l10n.authDoLater)),
        ),
      ],
    );
  }
}
