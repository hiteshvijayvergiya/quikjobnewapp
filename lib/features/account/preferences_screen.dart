import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/json.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../auth/session.dart';
import '../blog/blog_mine_screens.dart' show BlogNewsletterCard;
import '../notifications/push.dart';
import '../notifications/push_phone.dart';
import 'account_repository.dart';
import 'account_widgets.dart';
import '../../l10n/l10n.dart';

/// Help under each privacy switch, as on the web (labels come from the PrivacyOption enum).
String? privacyHelp(AppLocalizations l, String option) => switch (option) {
  'show_phone_on_ads' => l.accPrivacyHelpShowPhone,
  'show_online' => l.accPrivacyHelpShowOnline,
  'personalised_ads' => l.accPrivacyHelpPersonalisedAds,
  'profile_searchable' => l.accPrivacyHelpSearchable,
  'whatsapp_messages' => l.accPrivacyHelpWhatsapp,
  _ => null,
};

/// Holds the choices and saves each switch as it is flipped (PATCH /v1/me/preferences). A failure puts the switch
/// back and says why, as usePreferences on the web.
mixin _PreferencesSaver<W extends ConsumerStatefulWidget> on ConsumerState<W> {
  Preferences? prefs;
  String? error;

  Future<void> save(Json change, Preferences next, String what) async {
    final before = prefs;
    setState(() {
      prefs = next;
      error = null;
    });
    try {
      final saved = await ref.read(accountRepositoryProvider).updatePreferences(change);
      if (!mounted) return;
      setState(() => prefs = saved);
      // the "Personalised ads" switch lives on the session (MeResponse), which the banners read
      if (change.containsKey('privacy')) unawaited(ref.read(sessionProvider.notifier).refresh());
      unawaited(SemanticsService.sendAnnouncement(View.of(context), context.l10n.accSavedAnnounce(what), Directionality.of(context)));
    } on ApiException catch (e) {
      if (mounted) {
        setState(() {
          prefs = before;
          error = e.formMessage;
        });
      }
    }
  }

  /// The loaded choices, then the ones changed here.
  Widget withPrefs(Widget Function(Preferences p) build) => KeepData(
    value: ref.watch(preferencesProvider),
    onRetry: () => ref.invalidate(preferencesProvider),
    data: (loaded) => build(prefs ??= loaded),
  );
}

/// /account/notifications: what to be told about, and how. Only the topics for this account type (the API decides).
class NotificationSettingsScreen extends ConsumerStatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  ConsumerState<NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends ConsumerState<NotificationSettingsScreen> with _PreferencesSaver {
  void _flip(Preferences p, String topic, String channel, bool on, String what) {
    final now = p.notifications[topic] ?? const [];
    final channels = on ? [...now, channel] : now.where((c) => c != channel).toList();
    save(
      {
        'notifications': {topic: channels},
      },
      Preferences({...p.notifications, topic: channels}, p.privacy),
      what,
    );
  }

  @override
  Widget build(BuildContext context) {
    final enums = ref.watch(enumsProvider);
    // no SMS column while SMS is off (accounts.sms_enabled)
    final sms = ref.watch(settingsProvider).smsCodes;
    final channels = enums.options(Enums.notificationChannel).where((c) => c.value != 'sms' || sms).toList();
    return AccountPage(
      title: context.l10n.accountNotifications,
      icon: 'notifications',
      body: withPrefs((p) {
        final topics = enums.options(Enums.notificationTopic).where((t) => p.notifications.containsKey(t.value));
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            PageIntro(context.l10n.accNotifIntro),
            FormErrorBanner(error),
            const PushDeviceCard(),
            for (final t in topics)
              Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t.label, style: context.text.titleSmall),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final c in channels)
                            FilterChip(
                              label: Text(c.label),
                              tooltip: context.l10n.accTopicByChannel(t.label, c.label),
                              selected: p.notifications[t.value]!.contains(c.value),
                              onSelected: (on) => _flip(
                                p,
                                t.value,
                                c.value,
                                on,
                                on
                                    ? context.l10n.accTopicByChannelOn(t.label, c.label)
                                    : context.l10n.accTopicByChannelOff(t.label, c.label),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            if (ref.watch(settingsProvider).blogNewsletterOn) const BlogNewsletterCard(),
            const SizedBox(height: 4),
            Text(context.l10n.accSafetyMessagesAlways, style: context.text.bodySmall),
          ],
        );
      }),
    );
  }
}

/// "Notifications on this device": pop-ups on this phone (PushDevice on the web). Nothing where push cannot work.
class PushDeviceCard extends ConsumerStatefulWidget {
  const PushDeviceCard({super.key});

  @override
  ConsumerState<PushDeviceCard> createState() => _PushDeviceCardState();
}

class _PushDeviceCardState extends ConsumerState<PushDeviceCard> {
  var _busy = false;

  Future<void> _run(Future<void> Function() change) async {
    setState(() => _busy = true);
    try {
      await change();
    } catch (_) {
      // Firebase, the API or the network: the person can only try again
      if (mounted) showMessage(context, context.l10n.pushFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final push = ref.read(pushProvider.notifier);
    final (String text, String button, Future<void> Function() change) = switch (ref.watch(pushProvider).value) {
      PushState.on => (l.pushOnBody, l.pushTurnOff, push.turnOff),
      PushState.off => (l.pushOffBody, l.pushTurnOn, push.turnOn),
      PushState.blocked => (l.pushBlocked, l.pushOpenSettings, ref.read(pushPhoneProvider).openSettings),
      PushState.unavailable || null => ('', '', () async {}),
    };
    if (text.isEmpty) return const SizedBox.shrink();
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.pushTitle, style: context.text.titleSmall),
            const SizedBox(height: 4),
            Semantics(
              liveRegion: true,
              child: Text(text, style: context.text.bodyMedium?.copyWith(color: context.qj.ink2)),
            ),
            const SizedBox(height: 12),
            if (button == l.pushTurnOff)
              OutlinedButton(onPressed: _busy ? null : () => _run(change), child: Text(button))
            else
              FilledButton(onPressed: _busy ? null : () => _run(change), child: Text(button)),
          ],
        ),
      ),
    );
  }
}

/// /account/privacy: who sees your number, online status and profile.
class PrivacySettingsScreen extends ConsumerStatefulWidget {
  const PrivacySettingsScreen({super.key});

  @override
  ConsumerState<PrivacySettingsScreen> createState() => _PrivacySettingsScreenState();
}

class _PrivacySettingsScreenState extends ConsumerState<PrivacySettingsScreen> with _PreferencesSaver {
  @override
  Widget build(BuildContext context) {
    final enums = ref.watch(enumsProvider);
    return AccountPage(
      title: context.l10n.accountPrivacy,
      icon: 'privacy',
      body: withPrefs((p) {
        final options = enums.options(Enums.privacyOption).where((o) => p.privacy.containsKey(o.value));
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            PageIntro(context.l10n.accPrivacyIntro),
            FormErrorBanner(error),
            Card(
              child: Column(
                children: [
                  for (final o in options)
                    SwitchListTile(
                      title: Text(o.label, style: context.text.titleSmall),
                      subtitle: switch (privacyHelp(context.l10n, o.value)) {
                        final help? => Text(help),
                        null => null,
                      },
                      value: p.privacy[o.value]!,
                      onChanged: (on) => save(
                        {
                          'privacy': {o.value: on},
                        },
                        Preferences(p.notifications, {...p.privacy, o.value: on}),
                        on ? context.l10n.accOptionOn(o.label) : context.l10n.accOptionOff(o.label),
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}
