import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/theme_mode.dart';
import '../../core/config/enums.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../auth/session.dart';

/// The Account tab (prototype #/account): who is signed in, the menu, appearance and sign out.
class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(sessionProvider).value;
    final settings = ref.watch(settingsProvider);
    final enums = ref.watch(enumsProvider);
    final c = context.qj;

    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
        children: [
          if (me == null)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('You are not signed in', style: context.text.titleMedium),
                    const SizedBox(height: 4),
                    Text('Sign in to apply, save ads and chat.', style: context.text.bodyMedium),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        FilledButton(onPressed: () => context.push('/auth/login'), child: const Text('Log in')),
                        const SizedBox(width: 8),
                        OutlinedButton(onPressed: () => context.push('/auth/register'), child: const Text('Create account')),
                      ],
                    ),
                  ],
                ),
              ),
            )
          else ...[
            Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => context.push('/account/profile'),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: c.cobalt50,
                        child: Text(me.name.characters.first.toUpperCase(), style: context.text.titleLarge?.copyWith(color: c.cobalt)),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(me.name, style: context.text.titleMedium),
                            if (me.accountType != null) Text(enums.label(Enums.accountType, me.accountType), style: context.text.bodySmall),
                          ],
                        ),
                      ),
                      QjIcon(QjIcons.right, size: 18, color: c.ink3),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Column(
                children: [
                  if (me.phone != null)
                    _ContactTile(
                      icon: QjIcons.phone,
                      value: '+${settings.phoneCountryCode} ${me.phone}',
                      verified: me.phoneVerified,
                      onVerify: () => context.push('/auth/verify-otp?purpose=verify_phone&next=/account'),
                    ),
                  if (me.email != null)
                    _ContactTile(
                      icon: QjIcons.mail,
                      value: me.email!,
                      verified: me.emailVerified,
                      onVerify: () => context.push('/auth/verify-otp?purpose=verify_email&next=/account'),
                    ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                if (me?.isSeeker ?? false) _MenuTile(QjIcons.file, 'My applications', '/employee/applications'),
                if (me?.isSeeker ?? false) _MenuTile(QjIcons.bookmark, 'Saved jobs', '/employee/saved-jobs'),
                if (me != null) ...[
                  const _MenuTile(QjIcons.heart, 'Saved ads', '/saved/ads'),
                  const _MenuTile(QjIcons.tag, 'My ads', '/my-ads'),
                  const _MenuTile(QjIcons.hand, 'My local jobs', '/local-jobs/my'),
                ],
                const _MenuTile(QjIcons.help, 'Help and support', '/support'),
                const _MenuTile(QjIcons.shield, 'Safety tips', '/safety'),
                const _MenuTile(QjIcons.scale, 'Disclaimer and sources', '/disclaimer'),
              ],
            ),
          ),
          if (me != null) ...[
            const SizedBox(height: 12),
            // the web's account pages (ACCOUNT_NAV), in the same order
            const Card(
              child: Column(
                children: [
                  _MenuTile(QjIcons.user, 'Profile', '/account/profile'),
                  _MenuTile(QjIcons.coin, 'Coins and rewards', '/account/rewards'),
                  _MenuTile(QjIcons.phone, 'Phone and email', '/account/contact'),
                  _MenuTile(QjIcons.lock, 'Password', '/account/password'),
                  _MenuTile(QjIcons.monitor, 'Where you are logged in', '/account/sessions'),
                  _MenuTile(QjIcons.bell, 'Notifications', '/account/notifications'),
                  _MenuTile(QjIcons.eye, 'Privacy', '/account/privacy'),
                  _MenuTile(QjIcons.trash, 'Delete account', '/account/delete', danger: true),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          const _ThemePicker(),
          if (me != null) ...[
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: QjIcon(QjIcons.logout, size: 20, color: c.rose),
                title: Text('Sign out', style: context.text.titleSmall?.copyWith(color: c.rose)),
                onTap: () => _signOut(context, ref),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _signOut(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign out?'),
        content: const Text('You can sign in again any time.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Sign out')),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(sessionProvider.notifier).logout();
    if (context.mounted) showMessage(context, 'Signed out');
  }
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({required this.icon, required this.value, required this.verified, required this.onVerify});
  final String icon, value;
  final bool verified;
  final VoidCallback onVerify;

  @override
  Widget build(BuildContext context) => ListTile(
    leading: QjIcon(icon, size: 20, color: context.qj.ink2),
    title: Text(value, style: context.text.titleSmall),
    trailing: verified
        ? const Tag('Verified', icon: QjIcons.check, tone: TagTone.good)
        : TextButton(onPressed: onVerify, child: const Text('Verify')),
  );
}

class _MenuTile extends StatelessWidget {
  const _MenuTile(this.icon, this.label, this.path, {this.danger = false});
  final String icon, label, path;
  final bool danger;

  @override
  Widget build(BuildContext context) => ListTile(
    leading: QjIcon(icon, size: 20, color: danger ? context.qj.rose : context.qj.cobalt),
    title: Text(label, style: context.text.titleSmall?.copyWith(color: danger ? context.qj.rose : null)),
    trailing: QjIcon(QjIcons.right, size: 18, color: context.qj.ink3),
    onTap: () => context.push(path),
  );
}

class _ThemePicker extends ConsumerWidget {
  const _ThemePicker();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Appearance', style: context.text.titleSmall),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<ThemeMode>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(value: ThemeMode.system, label: Text('Auto')),
                  ButtonSegment(value: ThemeMode.light, label: Text('Light'), icon: QjIcon(QjIcons.sun, size: 16)),
                  ButtonSegment(value: ThemeMode.dark, label: Text('Dark'), icon: QjIcon(QjIcons.moon, size: 16)),
                ],
                selected: {mode},
                onSelectionChanged: (s) => ref.read(themeModeProvider.notifier).set(s.first),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
