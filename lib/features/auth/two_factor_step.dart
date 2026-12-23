import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import 'auth_widgets.dart';
import 'session.dart';

/// Second sign-in step for an account with an authenticator app (web TwoFactorStep): the 6-digit code, or one
/// of the backup codes. An expired or worn-out [challenge] sends the person back to the first step ([onRestart]).
class TwoFactorStep extends ConsumerStatefulWidget {
  const TwoFactorStep({super.key, required this.challenge, required this.onDone, required this.onRestart});
  final String challenge;

  /// Signed in; true when this cancelled a pending account deletion.
  final ValueChanged<bool> onDone;
  final VoidCallback onRestart;

  @override
  ConsumerState<TwoFactorStep> createState() => _TwoFactorStepState();
}

class _TwoFactorStepState extends ConsumerState<TwoFactorStep> {
  final _form = GlobalKey<FormState>();
  final _code = TextEditingController();
  final _focus = FocusNode();
  var _backup = false;
  var _busy = false;
  var _expired = false;
  ApiException? _error;

  @override
  void dispose() {
    _code.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    if (_busy) return; // a full code sends itself: the button may be tapped at the same moment
    setState(() => _error = null);
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      final step = await ref.read(sessionProvider.notifier).verifyTwoFactor(challenge: widget.challenge, code: _code.text);
      if (mounted) widget.onDone(step.restored);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        if (e.code == ApiErrorCode.unauthenticated) {
          _expired = true;
        } else {
          _error = e;
          _code.clear();
        }
      });
      _focus.requestFocus();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _toggle() => setState(() {
    _backup = !_backup;
    _error = null;
    _code.clear();
    _form.currentState?.reset();
    _focus.requestFocus();
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    if (_expired) {
      return AuthScaffold(
        scene: 'two-step',
        onBack: widget.onRestart,
        children: [
          AuthHeading(l.tfExpiredTitle, l.tfExpiredBody),
          FilledButton(onPressed: widget.onRestart, child: Text(l.tfBackToLogin)),
        ],
      );
    }
    final codeError = _error?.fieldError('code');
    return AuthScaffold(
      scene: 'two-step',
      onBack: widget.onRestart,
      children: [
        AuthHeading(l.tfTitle, _backup ? l.tfBackupBody : l.tfAppBody),
        FormErrorBanner(_error == null || codeError != null ? null : _error!.formMessage),
        Form(
          key: _form,
          child: _backup
              ? TextFormField(
                  key: const Key('two-factor-code'),
                  controller: _code,
                  focusNode: _focus,
                  autofocus: true,
                  keyboardType: TextInputType.visiblePassword,
                  autocorrect: false,
                  enableSuggestions: false,
                  inputFormatters: [LengthLimitingTextInputFormatter(12)],
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _verify(),
                  validator: ref.watch(validatorsProvider).secondFactor,
                  decoration: InputDecoration(
                    labelText: l.tfBackupLabel,
                    hintText: 'xxxxx-xxxxx',
                    errorText: codeError,
                    prefixIcon: const Padding(padding: EdgeInsets.all(12), child: QjIcon(QjIcons.key, size: 18)),
                  ),
                )
              : CodeField(
                  key: const Key('two-factor-code'),
                  controller: _code,
                  focusNode: _focus,
                  length: 6,
                  label: l.tfAppLabel,
                  validator: ref.watch(validatorsProvider).secondFactor,
                  errorText: codeError,
                  onCompleted: _verify,
                ),
        ),
        const SizedBox(height: 24),
        BusyButton(label: l.authVerifyLogin, busyLabel: l.authChecking, busy: _busy, onPressed: _verify),
        const SizedBox(height: 8),
        Center(
          child: TextButton.icon(
            onPressed: _busy ? null : _toggle,
            icon: QjIcon(_backup ? QjIcons.phone : QjIcons.key, size: 16),
            label: Text(_backup ? l.tfUseApp : l.tfUseBackup, textAlign: TextAlign.center),
          ),
        ),
      ],
    );
  }
}
