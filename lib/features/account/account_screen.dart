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
import '../limits/limits_screen.dart';
import '../tools/site_page.dart';
import 'my_plans.dart';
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

    final who = [
      if (me == null)
        SceneBanner(
          'account',
          minHeight: 176,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.accountNotSignedIn, style: context.text.headlineSmall),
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
        )
      else ...[
        SceneBanner(
          'account',
          ink: true,
          minHeight: 148,
          onTap: () => context.push('/account/profile'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProfileRing(me.completeness.percent),
              const SizedBox(height: 12),
              Text(me.name, style: context.text.headlineSmall?.copyWith(color: QjTokensLight.white)),
              if (me.accountType != null)
                Text(enums.label(Enums.accountType, me.accountType), style: context.text.bodySmall?.copyWith(color: QjTokensDark.ink2)),
            ],
          ),
        ),
        const SizedBox(height: 14),
        if (me.restrictions.isNotEmpty) ...[const LimitsNotice(), const SizedBox(height: 14)],
        const ProfileStepsCard(),
        const SizedBox(height: 14),
        const MyPlansCard(),
        _Rows([
          if (me.phone != null)
            _ContactTile(
              icon: 'ui/call',
              value: '+${settings.phoneCountryCode} ${me.phone}',
              verified: me.phoneVerified,
              onVerify: settings.smsCodes ? () => context.push('/auth/verify-otp?purpose=verify_phone&next=/account') : null,
            ),
          if (me.email != null)
            _ContactTile(
              icon: 'account/contact',
              value: me.email!,
              verified: me.emailVerified,
              onVerify: () => context.push('/auth/verify-otp?purpose=verify_email&next=/account'),
            ),
        ]),
      ],
    ];
    final menu = [
      _Rows([
        if (me?.isSeeker ?? false) _MenuTile('account/interviews', l.dashTitle, '/employee/dashboard'),
        if (me?.isSeeker ?? false) _MenuTile('account/resume', l.cpTitle, '/employee/profile'),
        if (me?.isSeeker ?? false) _MenuTile('account/applications', l.accountMyApplications, '/employee/applications'),
        if (me?.isSeeker ?? false) _MenuTile('account/saved', l.accountSavedJobs, '/employee/saved-jobs'),
        if (me?.isSeeker ?? false) _MenuTile('account/alerts', l.alertsJobTitle, '/employee/alerts'),
        if (me != null) ...[
          _MenuTile('ui/heart', l.accountSavedAds, '/saved/ads'),
          _MenuTile('ui/search', l.alertsAdTitle, '/saved/searches'),
          _MenuTile('account/my-ads', l.accountMyAds, '/my-ads'),
          _MenuTile('account/my-local-jobs', l.accountMyLocalJobs, '/local-jobs/my'),
          _MenuTile('account/interested', l.ljInterestedJobs, '/local-jobs/interested'),
          _MenuTile('account/feedback', l.blogMyPosts, '/account/blog-posts'),
          _MenuTile('account/saved', l.blogSavedPosts, '/account/saved-posts'),
        ],
        _WebTile('account/help', l.accountHelp, 'support'),
        _WebTile('ui/shield', l.accountSafety, 'safety'),
        _WebTile('tools/word-counter', l.accountDisclaimer, 'disclaimer'),
        _WebTile('account/privacy', l.accountPrivacyPolicy, 'privacy'),
        _WebTile('ui/edit', l.accountTerms, 'terms'),
      ]),
      if (me != null) ...[
        const SizedBox(height: 14),
        // the web's account pages (ACCOUNT_NAV), in the same order
        _Rows([
          _MenuTile('account/profile', l.accountProfile, '/account/profile'),
          _MenuTile('account/rewards', l.accountRewards, '/account/rewards'),
          _MenuTile('account/verification', l.accountVerification, '/account/verification'),
          _MenuTile('account/reviews', l.accountReviews, '/account/reviews'),
          _MenuTile('account/contact', l.accountContact, '/account/contact'),
          _MenuTile('account/password', l.accountPassword, '/account/password'),
          _MenuTile('account/two-step', l.tfTitle, '/account/two-step'),
          _MenuTile('account/password', l.sigTitle, '/account/sign-in'),
          _MenuTile('account/sessions', l.accountSessions, '/account/sessions'),
          _MenuTile('account/notifications', l.accountNotifications, '/account/notifications'),
          _MenuTile('account/privacy', l.accountPrivacy, '/account/privacy'),
          _MenuTile('account/feedback', l.accountFeedback, '/account/feedback'),
          _MenuTile('account/delete-account', l.accountDelete, '/account/delete', danger: true),
        ]),
      ],
      const SizedBox(height: 14),
      const _ThemePicker(),
      const SizedBox(height: 14),
      const LanguagePicker(),
      if (me != null) ...[
        const SizedBox(height: 14),
        _Rows([
          ListTile(
            leading: const Art('account/logout', size: 40),
            title: Text(l.accountSignOut, style: context.text.titleSmall?.copyWith(color: c.roseInk)),
            onTap: () => _signOut(context, ref),
          ),
        ]),
      ],
    ];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 4, 4, 14),
              child: Semantics(header: true, child: Text(l.navAccount, style: context.text.displaySmall?.copyWith(fontSize: 28))),
            ),
            TwoPane(sideFirst: true, gap: 14, side: who, main: menu),
          ],
        ),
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

/// Rows in one card.
class _Rows extends StatelessWidget {
  const _Rows(this.rows);
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: Clip.antiAlias,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(children: rows),
    ),
  );
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({required this.icon, required this.value, required this.verified, required this.onVerify});
  final String icon, value;
  final bool verified;

  /// null: this contact cannot be verified now.
  final VoidCallback? onVerify;

  @override
  Widget build(BuildContext context) => ListTile(
    leading: Art(icon, size: 40),
    title: Text(value, style: context.text.titleSmall),
    // under the address, so a long one keeps the full width
    subtitle: verified
        ? Align(
            alignment: AlignmentDirectional.centerStart,
            child: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Tag(context.l10n.commonVerified, icon: QjIcons.check, tone: TagTone.good),
            ),
          )
        : null,
    trailing: verified || onVerify == null ? null : TextButton(onPressed: onVerify, child: Text(context.l10n.commonVerify)),
  );
}

class _MenuTile extends StatelessWidget {
  const _MenuTile(this.icon, this.label, this.path, {this.danger = false});
  final String icon, label, path;
  final bool danger;

  @override
  Widget build(BuildContext context) => ListTile(
    leading: Art(icon, size: 40),
    title: Text(label, style: context.text.titleSmall?.copyWith(color: danger ? context.qj.roseInk : null)),
    trailing: QjIcon(QjIcons.right, size: 18, color: context.qj.ink3),
    onTap: () => context.push(path),
  );
}

/// A page of the website, opened in the browser.
class _WebTile extends ConsumerWidget {
  const _WebTile(this.icon, this.label, this.page);
  final String icon, label, page;

  @override
  Widget build(BuildContext context, WidgetRef ref) => ListTile(
    leading: Art(icon, size: 40),
    title: Text(label, style: context.text.titleSmall),
    trailing: QjIcon(QjIcons.ext, size: 16, color: context.qj.ink3),
    onTap: () => openWebPage(context, ref, page),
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
            Row(
              children: [
                const Art('account/theme', size: 40),
                const SizedBox(width: 16),
                Expanded(child: Text(context.l10n.accountAppearance, style: context.text.titleSmall)),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<ThemeMode>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(value: ThemeMode.system, label: Text(context.l10n.accountThemeAuto)),
                  ButtonSegment(
                    value: ThemeMode.light,
                    label: Text(context.l10n.accountThemeLight),
                    icon: const QjIcon(QjIcons.sun, size: 16),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    label: Text(context.l10n.accountThemeDark),
                    icon: const QjIcon(QjIcons.moon, size: 16),
                  ),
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
        leading: const Art('account/language', size: 40),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        title: Text(context.l10n.accountLanguage, style: context.text.titleSmall),
        subtitle: Text(picked == null ? context.l10n.accountLanguageSystem : languageName(picked)),
        trailing: QjIcon(QjIcons.right, size: 18, color: context.qj.ink3),
        onTap: () => showLanguageSheet(context, ref, withAuto: true),
      ),
    );
  }
}

/// Every language on offer, each in its own script; [withAuto] adds "Auto" (by phone and country) on top.
Future<void> showLanguageSheet(BuildContext context, WidgetRef ref, {bool withAuto = false}) {
  final picked = ref.read(localeProvider);
  final offered = ref.read(offeredLanguagesProvider);
  final auto = ref.read(autoLocaleProvider);
  final current = withAuto ? picked : ref.read(screenLocaleProvider);
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheet) => SafeArea(
      child: ListView(
        shrinkWrap: true,
        children: [
          for (final l in [if (withAuto) null, ...offered])
            ListTile(
              title: Text(l == null ? context.l10n.accountLanguageSystem : languageName(l)),
              subtitle: l == null ? Text(languageName(offered.contains(auto) ? auto : const Locale('en'))) : null,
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
