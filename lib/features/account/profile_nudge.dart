import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/ui/motion.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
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

/// How complete the profile is: a marigold ring that fills while its number counts up. Sits on an ink card.
class ProfileRing extends StatelessWidget {
  const ProfileRing(this.percent, {super.key});
  final int percent;

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.l10n.pnTitle(percent),
    excludeSemantics: true,
    child: SizedBox.square(
      dimension: 68,
      child: Stack(
        fit: StackFit.expand,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: percent / 100),
            duration: Duration(milliseconds: MediaQuery.disableAnimationsOf(context) ? 0 : 900),
            curve: Curves.easeOutCubic,
            builder: (_, t, _) => CircularProgressIndicator(
              value: t,
              strokeWidth: 6,
              strokeCap: StrokeCap.round,
              backgroundColor: QjTokensLight.white.withValues(alpha: .16),
              color: context.qj.marigold,
            ),
          ),
          Center(
            child: MediaQuery.withNoTextScaling(
              child: CountUp(
                percent,
                format: (n) => '$n%',
                style: context.text.titleLarge?.copyWith(color: QjTokensLight.white, fontSize: 17),
              ),
            ),
          ),
        ],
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
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: InkCard(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                ProfileRing(c.percent),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.pnTitle(c.percent), style: context.text.titleLarge?.copyWith(color: QjTokensLight.white)),
                      const SizedBox(height: 2),
                      Text(l.pnNext(next.label), style: context.text.bodyMedium?.copyWith(color: QjTokensDark.ink2)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            // wraps when the labels are long instead of overflowing
            Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                FilledButton.icon(
                  style: FilledButton.styleFrom(minimumSize: const Size(0, 46)),
                  onPressed: () => context.push(next.route),
                  icon: QjIcon(next.icon, size: 16),
                  label: Text(next.label),
                ),
                TextButton(
                  style: TextButton.styleFrom(foregroundColor: QjTokensDark.ink2),
                  onPressed: _notNow,
                  child: Text(l.pnNotNow),
                ),
              ],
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
              child: Text('${l.pnFinish} · ${c.percent}%', style: context.text.titleLarge),
            ),
            for (final step in c.missing)
              Builder(
                builder: (context) {
                  final s = profileStepInfo(l, step);
                  return ListTile(
                    leading: Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: context.qj.cobalt100, borderRadius: BorderRadius.circular(QjRadius.md)),
                      child: QjIcon(s.icon, size: 20, color: context.qj.cobalt),
                    ),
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
