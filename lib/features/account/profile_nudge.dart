import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../l10n/l10n.dart';
import '../auth/session.dart';

/// One step of the profile checklist (PROFILE_STEPS in shared): icon, words and the screen where it is done.
({String icon, String label, String hint, String route}) profileStepInfo(AppLocalizations l, String step) => switch (step) {
  'phone' => (icon: QjIcons.phone, label: l.pnPhone, hint: l.pnPhoneHint, route: '/account/contact'),
  'photo' => (icon: QjIcons.camera, label: l.pnPhoto, hint: l.pnPhotoHint, route: '/account/profile'),
  'city' => (icon: QjIcons.pin, label: l.pnCity, hint: l.pnCityHint, route: '/account/profile'),
  'headline' => (icon: QjIcons.brief, label: l.pnHeadline, hint: l.pnHeadlineHint, route: '/account/profile'),
  'about' => (icon: QjIcons.edit, label: l.pnAbout, hint: l.pnAboutHint, route: '/account/profile'),
  'email' => (icon: QjIcons.mail, label: l.pnEmail, hint: l.pnEmailHint, route: '/account/contact'),
  'password' => (icon: QjIcons.lock, label: l.pnPassword, hint: l.pnPasswordHint, route: '/account/password'),
  // a step added by a newer API: still a useful link
  _ => (icon: QjIcons.user, label: l.pnFinish, hint: '', route: '/account/profile'),
};

const _hideKey = 'profileNudge.hiddenUntil';
// "Not now" hides the home card for a while; it comes back until the profile is complete (owner rule)
const _hideFor = Duration(days: 2);

class _Meter extends StatelessWidget {
  const _Meter(this.percent);
  final int percent;

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.l10n.pnTitle(percent),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(99),
      child: LinearProgressIndicator(
        value: percent / 100,
        minHeight: 8,
        backgroundColor: context.qj.cobalt.withValues(alpha: .14),
        color: context.qj.cobalt,
      ),
    ),
  );
}

/// Home card for a signed-in person with a half-done profile: percent, next step, "Not now".
class ProfileNudgeCard extends ConsumerStatefulWidget {
  const ProfileNudgeCard({super.key});

  @override
  ConsumerState<ProfileNudgeCard> createState() => _ProfileNudgeCardState();
}

class _ProfileNudgeCardState extends ConsumerState<ProfileNudgeCard> {
  late bool _hidden = DateTime.now().millisecondsSinceEpoch < (ref.read(prefsProvider).getInt(_hideKey) ?? 0);

  void _notNow() {
    ref.read(prefsProvider).setInt(_hideKey, DateTime.now().add(_hideFor).millisecondsSinceEpoch);
    setState(() => _hidden = true);
  }

  @override
  Widget build(BuildContext context) {
    final c = ref.watch(sessionProvider).value?.completeness;
    if (_hidden || c == null || c.missing.isEmpty) return const SizedBox.shrink();
    final l = context.l10n;
    final next = profileStepInfo(l, c.missing.first);
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 8, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(l.pnTitle(c.percent), style: context.text.titleMedium),
                  ),
                ),
                TextButton(onPressed: _notNow, child: Text(l.pnNotNow)),
              ],
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l.pnNext(next.label), style: context.text.bodyMedium?.copyWith(color: context.qj.ink2)),
                  const SizedBox(height: 10),
                  _Meter(c.percent),
                  const SizedBox(height: 12),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: FilledButton.icon(onPressed: () => context.push(next.route), icon: QjIcon(next.icon, size: 16), label: Text(next.label)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The whole checklist on the Account tab; gone at 100%.
class ProfileStepsCard extends ConsumerWidget {
  const ProfileStepsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = ref.watch(sessionProvider).value?.completeness;
    if (c == null || c.missing.isEmpty) return const SizedBox.shrink();
    final l = context.l10n;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('${l.pnFinish} · ${c.percent}%', style: context.text.titleMedium),
                  const SizedBox(height: 10),
                  _Meter(c.percent),
                ],
              ),
            ),
            for (final step in c.missing)
              Builder(
                builder: (context) {
                  final s = profileStepInfo(l, step);
                  return ListTile(
                    leading: QjIcon(s.icon, size: 20),
                    title: Text(s.label),
                    subtitle: s.hint.isEmpty ? null : Text(s.hint),
                    trailing: const QjIcon(QjIcons.right, size: 16),
                    onTap: () => context.push(s.route),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
