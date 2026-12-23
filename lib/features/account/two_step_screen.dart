import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../auth/auth_widgets.dart';
import 'password_screen.dart' show currentPasswordError;
import 'account_repository.dart';
import 'account_widgets.dart';

/// The app's 6-digit code, spaces ignored (totpCode in shared).
String? totpCodeError(String? raw) => RegExp(r'^\d{6}$').hasMatch((raw ?? '').replaceAll(' ', '')) ? null : appL10n.valTotp;

/// The key in groups of four, easier to type into an authenticator app by hand.
String groupedKey(String secret) => RegExp('.{1,4}').allMatches(secret).map((m) => m[0]).join(' ');

enum _Confirm { off, newCodes }

/// /account/two-step (web TwoFactorPanel): turn on two-step verification with an authenticator app, save the
/// backup codes, get new ones, or turn it off. On a phone the app opens from the otpauth:// link; no QR needed.
class TwoStepScreen extends ConsumerStatefulWidget {
  const TwoStepScreen({super.key});

  @override
  ConsumerState<TwoStepScreen> createState() => _TwoStepScreenState();
}

class _TwoStepScreenState extends ConsumerState<TwoStepScreen> {
  ({String secret, String url})? _setup;
  List<String>? _codes;
  _Confirm? _confirm;
  var _busy = false;
  ApiException? _error;

  AccountRepository get _repo => ref.read(accountRepositoryProvider);

  Future<void> _start() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final s = await _repo.twoFactorSetup();
      if (mounted) setState(() => _setup = s);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _back() {
    ref.invalidate(twoFactorProvider);
    setState(() {
      _setup = null;
      _codes = null;
      _confirm = null;
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final Widget body;
    if (_codes != null) {
      body = _BackupCodes(codes: _codes!, onDone: _back);
    } else if (_setup != null) {
      body = _SetupStep(
        setup: _setup!,
        needsPassword: ref.read(twoFactorProvider).value?.needsPassword ?? false,
        onCancel: _back,
        onEnable: (code, password) async {
          final codes = await _repo.twoFactorEnable(code, password: password);
          if (mounted) setState(() => _codes = codes);
        },
      );
    } else if (_confirm != null) {
      final off = _confirm == _Confirm.off;
      body = _ConfirmStep(
        title: off ? l.tfConfirmOffTitle : l.tfConfirmNewTitle,
        text: off ? l.tfConfirmOffBody : l.tfConfirmNewBody,
        ok: off ? l.tfTurnOff : l.tfNewCodes,
        danger: off,
        onCancel: _back,
        onConfirm: (code) async {
          if (off) {
            await _repo.twoFactorDisable(code);
            if (!context.mounted) return;
            showMessage(context, l.tfTurnedOff);
            _back();
          } else {
            final codes = await _repo.twoFactorNewCodes(code);
            if (mounted) setState(() => _codes = codes);
          }
        },
      );
    } else {
      final status = ref.watch(twoFactorProvider);
      body = KeepData(
        value: status,
        onRetry: () => ref.invalidate(twoFactorProvider),
        data: (s) => _Status(
          status: s,
          busy: _busy,
          error: _error,
          onTurnOn: _start,
          onNewCodes: () => setState(() => _confirm = _Confirm.newCodes),
          onTurnOff: () => setState(() => _confirm = _Confirm.off),
        ),
      );
    }
    return PopScope(
      // a step inside the page: back returns to the status, not out of the page
      canPop: _setup == null && _confirm == null && _codes == null,
      onPopInvokedWithResult: (popped, _) {
        if (!popped) _back();
      },
      child: AccountPage(title: l.tfTitle, icon: 'two-step', body: body),
    );
  }
}

class _Status extends StatelessWidget {
  const _Status({
    required this.status,
    required this.busy,
    required this.error,
    required this.onTurnOn,
    required this.onNewCodes,
    required this.onTurnOff,
  });
  final TwoFactorStatus status;
  final bool busy;
  final ApiException? error;
  final VoidCallback onTurnOn, onNewCodes, onTurnOff;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.qj;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        PageIntro(l.tfPitch),
        if (!status.enabled)
          SettingsSection(
            title: l.tfOffTitle,
            icon: QjIcons.shield,
            children: [
              Text(l.tfOffBody, style: context.text.bodyMedium),
              const SizedBox(height: 16),
              if (!status.available)
                Callout(title: l.tfUnavailable, tone: CalloutTone.warn)
              else ...[
                FormErrorBanner(error?.formMessage),
                BusyButton(label: l.tfTurnOn, busyLabel: l.accChecking, busy: busy, onPressed: onTurnOn),
              ],
            ],
          )
        else ...[
          SettingsSection(
            title: l.tfOnTitle,
            icon: QjIcons.shield,
            children: [
              _Row(title: l.tfAppRow, text: l.tfOnSince(Fmt.ago(status.enabledAt))),
              const Divider(height: 28),
              _Row(
                title: l.tfBackupRow,
                text: status.backupCodesLeft > 0 ? l.tfCodesLeft(status.backupCodesLeft) : l.tfNoneLeft,
                warn: status.backupCodesLeft == 0,
              ),
              const SizedBox(height: 12),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: OutlinedButton.icon(onPressed: onNewCodes, icon: const QjIcon(QjIcons.refresh, size: 16), label: Text(l.tfNewCodes)),
              ),
            ],
          ),
          SettingsSection(
            title: l.tfTurnOff,
            icon: QjIcons.unlock,
            danger: true,
            children: [
              Text(l.tfOffWarning, style: context.text.bodyMedium),
              const SizedBox(height: 12),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: c.rose,
                    side: BorderSide(color: c.rose.withValues(alpha: .5)),
                  ),
                  onPressed: onTurnOff,
                  child: Text(l.tfTurnOff),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.title, required this.text, this.warn = false});
  final String title, text;
  final bool warn;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: context.text.titleSmall),
      const SizedBox(height: 2),
      Text(text, style: context.text.bodyMedium?.copyWith(color: warn ? context.qj.rose : context.qj.ink2)),
    ],
  );
}

/// A numbered step of the set-up (web .tf-steps).
class _Step extends StatelessWidget {
  const _Step(this.n, this.title, {this.text, this.child});
  final int n;
  final String title;
  final String? text;
  final Widget? child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 26,
          height: 26,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: context.qj.cobalt.withValues(alpha: .12), shape: BoxShape.circle),
          child: Text(
            '$n',
            style: context.text.labelLarge?.copyWith(color: context.qj.cobalt, fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 3),
                child: Text(title, style: context.text.titleSmall),
              ),
              if (text != null) ...[const SizedBox(height: 4), Text(text!, style: context.text.bodyMedium?.copyWith(color: context.qj.ink2))],
              if (child != null) ...[const SizedBox(height: 10), child!],
            ],
          ),
        ),
      ],
    ),
  );
}

class _SetupStep extends ConsumerStatefulWidget {
  const _SetupStep({required this.setup, required this.needsPassword, required this.onEnable, required this.onCancel});
  final ({String secret, String url}) setup;
  final bool needsPassword;
  final Future<void> Function(String code, String? password) onEnable;
  final VoidCallback onCancel;

  @override
  ConsumerState<_SetupStep> createState() => _SetupStepState();
}

class _SetupStepState extends ConsumerState<_SetupStep> {
  final _form = GlobalKey<FormState>();
  final _code = TextEditingController();
  final _password = TextEditingController();
  var _busy = false;
  ApiException? _error;

  @override
  void dispose() {
    _code.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _open() async {
    final opened = await launchUrl(Uri.parse(widget.setup.url), mode: LaunchMode.externalApplication).catchError((_) => false);
    if (!opened && mounted) showMessage(context, context.l10n.tfNoApp);
  }

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.setup.secret));
    if (mounted) showMessage(context, context.l10n.tfKeyCopied);
  }

  Future<void> _submit() async {
    setState(() => _error = null);
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      await widget.onEnable(_code.text.replaceAll(' ', ''), widget.needsPassword ? _password.text : null);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final codeError = _error?.fieldError('code');
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        SettingsSection(
          title: l.tfSetupTitle,
          icon: QjIcons.shield,
          children: [
            _Step(1, l.tfStep1, text: l.tfStep1Body),
            _Step(
              2,
              l.tfStep2(ref.watch(settingsProvider).siteName),
              text: l.tfStep2Body,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FilledButton.icon(onPressed: _open, icon: const QjIcon(QjIcons.ext, size: 16), label: Text(l.tfOpenApp)),
                  const SizedBox(height: 12),
                  Text(l.tfKeyLabel, style: context.text.bodySmall),
                  const SizedBox(height: 4),
                  SelectableText(
                    groupedKey(widget.setup.secret),
                    style: context.text.titleMedium?.copyWith(fontFamily: 'monospace', letterSpacing: 1),
                  ),
                  TextButton.icon(onPressed: _copy, icon: const QjIcon(QjIcons.copy, size: 16), label: Text(l.tfCopyKey)),
                ],
              ),
            ),
            _Step(
              3,
              l.tfStep3,
              child: Form(
                key: _form,
                child: Column(
                  children: [
                    if (widget.needsPassword) ...[
                      PasswordField(
                        key: const Key('two-step-password'),
                        controller: _password,
                        label: l.accYourPassword,
                        validator: (s) => currentPasswordError(s, ref.read(settingsProvider).passwordMax),
                        errorText: _error?.fieldError('password'),
                      ),
                      const SizedBox(height: 12),
                    ],
                    TextFormField(
                      key: const Key('two-step-enable-code'),
                      controller: _code,
                      keyboardType: TextInputType.number,
                      autofillHints: const [AutofillHints.oneTimeCode],
                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\d ]')), LengthLimitingTextInputFormatter(7)],
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _submit(),
                      validator: totpCodeError,
                      decoration: InputDecoration(labelText: l.tfAppLabel, hintText: '123 456', errorText: codeError),
                    ),
                  ],
                ),
              ),
            ),
            FormErrorBanner(_error == null || codeError != null || _error!.fieldError('password') != null ? null : _error!.formMessage),
            BusyButton(label: l.tfTurnOn, busyLabel: l.accChecking, busy: _busy, onPressed: _submit),
            const SizedBox(height: 4),
            TextButton(onPressed: _busy ? null : widget.onCancel, child: Text(l.commonCancel)),
          ],
        ),
      ],
    );
  }
}

class _BackupCodes extends StatelessWidget {
  const _BackupCodes({required this.codes, required this.onDone});
  final List<String> codes;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        SettingsSection(
          title: l.tfSaveTitle,
          icon: QjIcons.key,
          children: [
            Text(l.tfSaveBody, style: context.text.bodyMedium),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: context.qj.ink.withValues(alpha: .04), borderRadius: BorderRadius.circular(QjRadius.md)),
              child: Wrap(
                spacing: 20,
                runSpacing: 8,
                children: [
                  for (final c in codes)
                    SizedBox(
                      width: 120,
                      child: SelectableText(c, style: context.text.titleSmall?.copyWith(fontFamily: 'monospace')),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: codes.join('\n')));
                  if (context.mounted) showMessage(context, l.tfCodesCopied);
                },
                icon: const QjIcon(QjIcons.copy, size: 16),
                label: Text(l.tfCopyAll),
              ),
            ),
            const SizedBox(height: 8),
            FilledButton(onPressed: onDone, child: Text(l.tfSaved)),
          ],
        ),
      ],
    );
  }
}

class _ConfirmStep extends ConsumerStatefulWidget {
  const _ConfirmStep({
    required this.title,
    required this.text,
    required this.ok,
    required this.danger,
    required this.onConfirm,
    required this.onCancel,
  });
  final String title, text, ok;
  final bool danger;
  final Future<void> Function(String code) onConfirm;
  final VoidCallback onCancel;

  @override
  ConsumerState<_ConfirmStep> createState() => _ConfirmStepState();
}

class _ConfirmStepState extends ConsumerState<_ConfirmStep> {
  final _form = GlobalKey<FormState>();
  final _code = TextEditingController();
  var _busy = false;
  ApiException? _error;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _error = null);
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      await widget.onConfirm(_code.text);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final codeError = _error?.fieldError('code');
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        SettingsSection(
          title: widget.title,
          icon: widget.danger ? QjIcons.unlock : QjIcons.refresh,
          danger: widget.danger,
          children: [
            Text(widget.text, style: context.text.bodyMedium),
            const SizedBox(height: 16),
            FormErrorBanner(_error == null || codeError != null || _error!.fieldError('password') != null ? null : _error!.formMessage),
            Form(
              key: _form,
              child: TextFormField(
                key: const Key('two-step-confirm-code'),
                controller: _code,
                autofocus: true,
                keyboardType: TextInputType.visiblePassword,
                autocorrect: false,
                enableSuggestions: false,
                inputFormatters: [LengthLimitingTextInputFormatter(12)],
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _submit(),
                validator: ref.watch(validatorsProvider).secondFactor,
                decoration: InputDecoration(labelText: l.tfConfirmLabel, hintText: '123 456', errorText: codeError),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: widget.danger
                      ? FilledButton(
                          style: FilledButton.styleFrom(backgroundColor: context.qj.rose),
                          onPressed: _busy ? null : _submit,
                          child: Text(_busy ? l.accChecking : widget.ok),
                        )
                      : BusyButton(label: widget.ok, busyLabel: l.accChecking, busy: _busy, onPressed: _submit),
                ),
                const SizedBox(width: 12),
                TextButton(onPressed: _busy ? null : widget.onCancel, child: Text(l.commonCancel)),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
