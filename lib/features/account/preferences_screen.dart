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
import 'account_repository.dart';
import 'account_widgets.dart';

/// Help under each privacy switch, as on the web (labels come from the PrivacyOption enum).
const privacyHelp = {
  'show_phone_on_ads': 'Off: buyers reach you by chat only',
  'show_online': 'Others see "Online" in chat',
  'personalised_ads': 'Use my activity to show relevant ads',
  'profile_searchable': 'Your resume appears in employer search',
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
      unawaited(SemanticsService.sendAnnouncement(View.of(context), '$what. Saved.', Directionality.of(context)));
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
  Widget withPrefs(Widget Function(Preferences p) build) =>
      KeepData(value: ref.watch(preferencesProvider), onRetry: () => ref.invalidate(preferencesProvider), data: (loaded) => build(prefs ??= loaded));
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
    final channels = enums.options(Enums.notificationChannel);
    return AccountPage(
      title: 'Notifications',
      body: withPrefs((p) {
        final topics = enums.options(Enums.notificationTopic).where((t) => p.notifications.containsKey(t.value));
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            const PageIntro('Choose what you hear about, and where. Changes save as you go.'),
            FormErrorBanner(error),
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
                              tooltip: '${t.label} by ${c.label}',
                              selected: p.notifications[t.value]!.contains(c.value),
                              onSelected: (on) => _flip(p, t.value, c.value, on, '${t.label} by ${c.label} ${on ? 'on' : 'off'}'),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 4),
            Text("Messages about your account's safety, like login codes, are always sent.", style: context.text.bodySmall),
          ],
        );
      }),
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
      title: 'Privacy',
      body: withPrefs((p) {
        final options = enums.options(Enums.privacyOption).where((o) => p.privacy.containsKey(o.value));
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            const PageIntro('Decide what others see. Changes save as you go.'),
            FormErrorBanner(error),
            Card(
              child: Column(
                children: [
                  for (final o in options)
                    SwitchListTile(
                      title: Text(o.label, style: context.text.titleSmall),
                      subtitle: privacyHelp[o.value] == null ? null : Text(privacyHelp[o.value]!),
                      value: p.privacy[o.value]!,
                      onChanged: (on) => save(
                        {
                          'privacy': {o.value: on},
                        },
                        Preferences(p.notifications, {...p.privacy, o.value: on}),
                        '${o.label} ${on ? 'on' : 'off'}',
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
