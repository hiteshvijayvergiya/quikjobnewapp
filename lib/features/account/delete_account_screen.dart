import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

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
import 'password_screen.dart' show currentPasswordError;

/// The word typed to confirm (DELETE_CONFIRM_WORD in shared/src/schemas/account.ts; not served by the API).
const deleteConfirmWord = 'DELETE';

/// accountDeleteSchema's confirm check, with its words.
String? deleteConfirmError(String? v) => (v ?? '').trim() == deleteConfirmWord ? null : 'Type $deleteConfirmWord to confirm.';

/// /account/delete: the in-app deletion that /account-deletion on the website describes, with the undo window from
/// accounts.delete_grace_days (web DeleteForm). The session ends with it.
class DeleteAccountScreen extends ConsumerWidget {
  const DeleteAccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => AccountPage(
    title: 'Delete account',
    body: KeepData(
      value: ref.watch(profileProvider),
      onRetry: () => ref.invalidate(profileProvider),
      data: (p) => _DeleteForm(hasPassword: p.hasPassword),
    ),
  );
}

class _DeleteForm extends ConsumerStatefulWidget {
  const _DeleteForm({required this.hasPassword});
  final bool hasPassword;

  @override
  ConsumerState<_DeleteForm> createState() => _DeleteFormState();
}

class _DeleteFormState extends ConsumerState<_DeleteForm> {
  final _form = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  var _busy = false;
  ApiException? _error;

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  String _days(int n) => n == 1 ? '1 day' : '$n days';

  Future<void> _submit() async {
    setState(() => _error = null);
    if (!_form.currentState!.validate()) return;
    final grace = ref.read(settingsProvider).deleteGraceDays;
    final ok = await confirmAction(
      context,
      title: 'Delete your account for good?',
      text: 'You are logged out on every device. Log in within ${_days(grace)} to cancel. After that it can\'t be undone.',
      ok: 'Delete my account',
      danger: true,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    DateTime? deleteAfter;
    try {
      deleteAfter = await ref
          .read(accountRepositoryProvider)
          .deleteAccount(password: widget.hasPassword ? _password.text : null, confirm: _confirm.text);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
      return;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    if (!mounted) return;
    // the server ended the session: say what happens next, then drop it here and go home
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        icon: QjIcon(QjIcons.trash, size: 28, color: context.qj.rose),
        title: const Text('Your account is scheduled for deletion'),
        content: Text(
          'You are logged out everywhere and your profile and posts are hidden. Changed your mind? '
          'Log in before ${deleteAfter == null ? 'the end of the undo window' : Fmt.date(deleteAfter)} and it is cancelled.',
        ),
        actions: [FilledButton(onPressed: () => Navigator.pop(context), child: const Text('Go to the home page'))],
      ),
    );
    await ref.read(sessionProvider.notifier).expired();
    if (mounted) context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    final grace = ref.watch(settingsProvider).deleteGraceDays;
    final siteUrl = ref.watch(configProvider).siteUrl;
    final c = context.qj;
    final top = _error == null || _error!.fieldError('password') != null || _error!.fieldError('confirm') != null ? null : _error!.formMessage;
    Widget bullet(String text) => Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('•  '),
          Expanded(child: Text(text, style: context.text.bodyMedium)),
        ],
      ),
    );
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            style: TextButton.styleFrom(padding: EdgeInsets.zero),
            onPressed: () =>
                launchUrl(Uri.parse('${siteUrl.replaceFirst(RegExp(r'/$'), '')}/account-deletion'), mode: LaunchMode.externalApplication),
            icon: const QjIcon(QjIcons.ext, size: 16),
            label: const Text('Read what is deleted and what is kept'),
          ),
        ),
        const SizedBox(height: 8),
        SettingsSection(
          title: 'Delete your account for good',
          icon: QjIcons.alert,
          danger: true,
          children: [
            Form(
              key: _form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FormErrorBanner(top),
                  bullet('Your profile, ads and local job posts are hidden at once, and you are logged out on every device.'),
                  bullet('Log in within ${_days(grace)} to cancel. After that it can\'t be undone.'),
                  bullet('Paid plans are not refunded.'),
                  const SizedBox(height: 12),
                  if (widget.hasPassword) ...[
                    PasswordField(
                      controller: _password,
                      label: 'Your password',
                      validator: (s) => currentPasswordError(s, ref.read(settingsProvider).passwordMax),
                      errorText: _error?.fieldError('password'),
                    ),
                    const SizedBox(height: 16),
                  ],
                  TextFormField(
                    controller: _confirm,
                    autocorrect: false,
                    enableSuggestions: false,
                    textCapitalization: TextCapitalization.characters,
                    inputFormatters: [LengthLimitingTextInputFormatter(20)],
                    validator: deleteConfirmError,
                    onFieldSubmitted: (_) => _submit(),
                    decoration: InputDecoration(labelText: 'Type $deleteConfirmWord to confirm', errorText: _error?.fieldError('confirm')),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(backgroundColor: c.rose),
                      onPressed: _busy ? null : _submit,
                      icon: _busy
                          ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                          : const QjIcon(QjIcons.trash, size: 16, color: Colors.white),
                      label: const Text('Delete my account'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextButton(onPressed: _busy ? null : () => context.canPop() ? context.pop() : context.go('/account'), child: const Text('Cancel')),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
