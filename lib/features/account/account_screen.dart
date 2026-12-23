import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/locale.dart';
import '../../app/theme_mode.dart';
import '../../core/config/enums.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../auth/session.dart';
import 'profile_nudge.dart';

/// The Account tab (prototype #/account): who is signed in, the menu, appearance and sign out.
class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(sessionProvider).value;
    final settings = ref.watch(settingsProvider);
    final enums = ref.watch(enumsProvider);
    final c = context.qj;
    final l = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l.navAccount)),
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
                    Text(l.accountNotSignedIn, style: context.text.titleMedium),
                    const SizedBox(height: 4),
                    Text(l.accountSignInPitch, style: context.text.bodyMedium),
                    const SizedBox(height: 14),
                    // wraps when the two labels are long (Urdu, Malayalam) instead of overflowing
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        FilledButton(onPressed: () => context.push('/auth/login'), child: Text(l.commonLogIn)),
                        OutlinedButton(onPressed: () => context.push('/auth/register'), child: Text(l.commonCreateAccount)),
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
            const ProfileStepsCard(),
            const SizedBox(height: 12),
            Card(
              child: Column(
                children: [
                  if (me.phone != null)
                    _ContactTile(
                      icon: QjIcons.phone,
                      value: '+${settings.phoneCountryCode} ${me.phone}',
                      verified: me.phoneVerified,
                      onVerify: settings.smsCodes ? () => context.push('/auth/verify-otp?purpose=verify_phone&next=/account') : null,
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
                if (me?.isSeeker ?? false) _MenuTile(QjIcons.file, l.accountMyApplications, '/employee/applications'),
                if (me?.isSeeker ?? false) _MenuTile(QjIcons.bookmark, l.accountSavedJobs, '/employee/saved-jobs'),
                if (me?.isSeeker ?? false) _MenuTile(QjIcons.bell, l.alertsJobTitle, '/employee/alerts'),
                if (me != null) ...[
                  _MenuTile(QjIcons.heart, l.accountSavedAds, '/saved/ads'),
                  _MenuTile(QjIcons.search, l.alertsAdTitle, '/saved/searches'),
                  _MenuTile(QjIcons.tag, l.accountMyAds, '/my-ads'),
                  _MenuTile(QjIcons.hand, l.accountMyLocalJobs, '/local-jobs/my'),
                ],
                _MenuTile(QjIcons.help, l.accountHelp, '/support'),
                _MenuTile(QjIcons.shield, l.accountSafety, '/safety'),
                _MenuTile(QjIcons.scale, l.accountDisclaimer, '/disclaimer'),
              ],
            ),
          ),
          if (me != null) ...[
            const SizedBox(height: 12),
            // the web's account pages (ACCOUNT_NAV), in the same order
            Card(
              child: Column(
                children: [
                  _MenuTile(QjIcons.user, l.accountProfile, '/account/profile'),
                  _MenuTile(QjIcons.coin, l.accountRewards, '/account/rewards'),
                  _MenuTile(QjIcons.phone, l.accountContact, '/account/contact'),
                  _MenuTile(QjIcons.lock, l.accountPassword, '/account/password'),
                  _MenuTile(QjIcons.shield, l.tfTitle, '/account/two-step'),
                  _MenuTile(QjIcons.monitor, l.accountSessions, '/account/sessions'),
                  _MenuTile(QjIcons.bell, l.accountNotifications, '/account/notifications'),
                  _MenuTile(QjIcons.eye, l.accountPrivacy, '/account/privacy'),
                  _MenuTile(QjIcons.trash, l.accountDelete, '/account/delete', danger: true),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          const _ThemePicker(),
          const SizedBox(height: 12),
          const LanguagePicker(),
          if (me != null) ...[
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: QjIcon(QjIcons.logout, size: 20, color: c.rose),
                title: Text(l.accountSignOut, style: context.text.titleSmall?.copyWith(color: c.roseInk)),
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
        title: Text(context.l10n.accountSignOutQ),
        content: Text(context.l10n.accountSignOutBody),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(context.l10n.commonCancel)),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: Text(context.l10n.accountSignOut)),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(sessionProvider.notifier).logout();
    if (context.mounted) showMessage(context, context.l10n.accountSignedOut);
  }
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({required this.icon, required this.value, required this.verified, required this.onVerify});
  final String icon, value;
  final bool verified;

  /// null: this contact cannot be verified now.
  final VoidCallback? onVerify;

  @override
  Widget build(BuildContext context) => ListTile(
    leading: QjIcon(icon, size: 20, color: context.qj.ink2),
    title: Text(value, style: context.text.titleSmall),
    trailing: verified
        ? Tag(context.l10n.commonVerified, icon: QjIcons.check, tone: TagTone.good)
        : onVerify == null
        ? null
        : TextButton(onPressed: onVerify, child: Text(context.l10n.commonVerify)),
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
            Text(context.l10n.accountAppearance, style: context.text.titleSmall),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<ThemeMode>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(value: ThemeMode.system, label: Text(context.l10n.accountThemeAuto)),
                  ButtonSegment(value: ThemeMode.light, label: Text(context.l10n.accountThemeLight), icon: const QjIcon(QjIcons.sun, size: 16)),
                  ButtonSegment(value: ThemeMode.dark, label: Text(context.l10n.accountThemeDark), icon: const QjIcon(QjIcons.moon, size: 16)),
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

/// Auto (by country, [autoLocale]), English, Hinglish or Hindi. Names stay in their own script so anyone can find theirs.
class LanguagePicker extends ConsumerWidget {
  const LanguagePicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final picked = ref.watch(localeProvider);
    // twelve languages do not fit a chip row at 360 dp: one row with the current pick, the list in a sheet
    return Card(
      child: ListTile(
        leading: QjIcon(QjIcons.globe, size: 20, color: context.qj.cobalt),
        title: Text(context.l10n.accountLanguage, style: context.text.titleSmall),
        subtitle: Text(picked == null ? context.l10n.accountLanguageSystem : languageName(picked)),
        trailing: QjIcon(QjIcons.right, size: 18, color: context.qj.ink3),
        onTap: () => showLanguageSheet(context, ref, withAuto: true),
      ),
    );
  }
}

/// Every language the app has, each in its own script; [withAuto] adds "Auto" (by phone and country) on top.
Future<void> showLanguageSheet(BuildContext context, WidgetRef ref, {bool withAuto = false}) {
  final picked = ref.read(localeProvider);
  final auto = ref.read(autoLocaleProvider);
  final current = withAuto ? picked : picked ?? auto;
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheet) => SafeArea(
      child: ListView(
        shrinkWrap: true,
        children: [
          for (final l in [if (withAuto) null, ...appLanguages])
            ListTile(
              title: Text(l == null ? context.l10n.accountLanguageSystem : languageName(l)),
              subtitle: l == null ? Text(languageName(auto)) : null,
              trailing: l == current ? const QjIcon(QjIcons.check, size: 20) : null,
              selected: l == current,
              onTap: () {
                ref.read(localeProvider.notifier).set(l);
                Navigator.pop(sheet);
              },
            ),
        ],
      ),
    ),
  );
}
