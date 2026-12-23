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
import '../../l10n/l10n.dart';
import '../tools/site_page.dart';
import 'password_screen.dart' show currentPasswordError;

/// The word typed to confirm (DELETE_CONFIRM_WORD in shared/src/schemas/account.ts; not served by the API).
const deleteConfirmWord = 'DELETE';

/// accountDeleteSchema's confirm check, with its words.
String? deleteConfirmError(String? v) => (v ?? '').trim() == deleteConfirmWord ? null : appL10n.accDeleteTypeToConfirmErr(deleteConfirmWord);

/// /account/delete: the in-app deletion that /account-deletion on the website describes, with the undo window from
/// accounts.delete_grace_days (web DeleteForm). The session ends with it.
class DeleteAccountScreen extends ConsumerWidget {
  const DeleteAccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => AccountPage(
    title: context.l10n.accountDelete,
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

  Future<void> _submit() async {
    setState(() => _error = null);
    if (!_form.currentState!.validate()) return;
    final grace = ref.read(settingsProvider).deleteGraceDays;
    final ok = await confirmAction(
      context,
      title: context.l10n.accDeleteForGoodQ,
      text: context.l10n.accDeleteConfirmText(grace),
      ok: context.l10n.accDeleteMyAccount,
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
        title: Text(context.l10n.accDeleteScheduled),
        content: Text(context.l10n.accDeleteScheduledBody(deleteAfter == null ? context.l10n.accDeleteUndoWindowEnd : Fmt.date(deleteAfter))),
        actions: [FilledButton(onPressed: () => Navigator.pop(context), child: Text(context.l10n.accGoToHomePage))],
      ),
    );
    await ref.read(sessionProvider.notifier).expired();
    if (mounted) context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    final grace = ref.watch(settingsProvider).deleteGraceDays;
    final siteUrl = ref.watch(siteUrlProvider);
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
          alignment: AlignmentDirectional.centerStart,
          child: TextButton.icon(
            style: TextButton.styleFrom(padding: EdgeInsets.zero),
            onPressed: () =>
                launchUrl(Uri.parse('${siteUrl.replaceFirst(RegExp(r'/$'), '')}/account-deletion'), mode: LaunchMode.externalApplication),
            icon: const QjIcon(QjIcons.ext, size: 16),
            label: Text(context.l10n.accDeleteReadWhat),
          ),
        ),
        const SizedBox(height: 8),
        SettingsSection(
          title: context.l10n.accDeleteForGood,
          icon: QjIcons.alert,
          danger: true,
          children: [
            Form(
              key: _form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FormErrorBanner(top),
                  bullet(context.l10n.accDeleteBullet1),
                  bullet(context.l10n.accDeleteBullet2(grace)),
                  bullet(context.l10n.accDeleteBullet3),
                  const SizedBox(height: 12),
                  if (widget.hasPassword) ...[
                    PasswordField(
                      controller: _password,
                      label: context.l10n.accYourPassword,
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
                    decoration: InputDecoration(
                      labelText: context.l10n.accDeleteTypeToConfirm(deleteConfirmWord),
                      errorText: _error?.fieldError('confirm'),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(backgroundColor: c.rose),
                      onPressed: _busy ? null : _submit,
                      icon: _busy
                          ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2, color: QjTokensLight.white))
                          : const QjIcon(QjIcons.trash, size: 16, color: QjTokensLight.white),
                      label: Text(context.l10n.accDeleteMyAccount),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: _busy ? null : () => context.canPop() ? context.pop() : context.go('/account'),
                    child: Text(context.l10n.commonCancel),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
