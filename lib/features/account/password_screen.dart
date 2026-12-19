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
import 'account_repository.dart';
import 'account_widgets.dart';

/// "Type it again" and "different from the current one" (passwordChangeSchema's refine), with the web's words.
String? passwordAgainError(String newPassword, String again) =>
    again == newPassword ? null : (again.isEmpty ? 'Type the new password again.' : "Passwords don't match.");

/// The current password is only checked for being there (older ones may not meet today's rules), with the API's words.
String? currentPasswordError(String? v, int max) {
  final p = v ?? '';
  if (p.isEmpty) return 'Enter your current password.';
  return p.length > max ? "That isn't your current password." : null;
}

/// /account/password: change the password, or set the first one. The API checks the current one and signs out
/// every other device (web PasswordForm).
class PasswordScreen extends ConsumerWidget {
  const PasswordScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    return AccountPage(
      title: profile.value?.hasPassword == false ? 'Set a password' : 'Change password',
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
          '${widget.changedAt == null ? '' : 'Last changed ${Fmt.ago(widget.changedAt)}. '}'
          '${_had ? "Use a password you don't use anywhere else. Other devices are logged out." : 'Log in with your email or number and this password.'}',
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
                        label: 'Current password',
                        validator: (s) => currentPasswordError(s, ref.read(settingsProvider).passwordMax),
                        errorText: _error?.fieldError('currentPassword'),
                      ),
                      const SizedBox(height: 16),
                    ],
                    PasswordField(
                      controller: _new,
                      label: 'New password',
                      newPassword: true,
                      validator: (s) =>
                          v.newPassword(s) ?? (_had && s == _current.text ? 'Your new password must be different from the current one.' : null),
                      errorText: _error?.fieldError('newPassword'),
                    ),
                    const SizedBox(height: 16),
                    PasswordField(
                      controller: _again,
                      label: 'Type it again',
                      newPassword: true,
                      validator: (s) => passwordAgainError(_new.text, s ?? ''),
                      onSubmitted: _submit,
                    ),
                    if (_had)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton(onPressed: () => context.push('/auth/forgot-password'), child: const Text('Forgot your current password?')),
                      ),
                    const SizedBox(height: 12),
                    BusyButton(label: _had ? 'Update password' : 'Set password', busyLabel: 'Checking', busy: _busy, onPressed: _submit),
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
                    Text('A strong password has', style: context.text.titleSmall),
                  ],
                ),
                const SizedBox(height: 8),
                _Rule('At least $min characters', value.length >= min),
                _Rule('A number', RegExp(r'\d').hasMatch(value)),
                _Rule('A symbol, like ! or -', RegExp('[^A-Za-z0-9]').hasMatch(value)),
                const SizedBox(height: 8),
                Text('Three random words with a number, like mango-river-42, are strong and easy to remember.', style: context.text.bodySmall),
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
        title: 'Password changed',
        message:
            'Use your new password next time you log in.'
            '${ended > 0 ? ' We logged you out on ${ended == 1 ? '1 other device' : '$ended other devices'}.' : ''}',
        action: OutlinedButton(onPressed: () => context.push('/account/sessions'), child: const Text('See where you are logged in')),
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
    label: '$label: ${ok ? 'done' : 'not yet'}',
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
