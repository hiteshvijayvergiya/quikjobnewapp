import 'dart:io' show Platform;

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/config/app_update.dart';
import '../../core/config/public_settings.dart';
import '../../core/config/setting_defaults.g.dart';
import '../../core/ui/theme.dart';
import '../../l10n/l10n.dart';
import 'scene_page.dart';

/// The update this phone needs now (app.* versions staff set in admin).
AppUpdate appUpdateNow(PublicSettings s) => appUpdateFor(s, ios: Platform.isIOS, version: appVersion);

/// Staff's own words, or the app's text in the person's language while staff kept the default.
String _message(BuildContext context, PublicSettings s) =>
    s.updateMessage.isEmpty || s.updateMessage == settingDefaults['app.update_message'] ? context.l10n.updateMessage : s.updateMessage;

/// Opens the store page; false when there is none or it would not open.
Future<bool> _openStore(PublicSettings s, {required bool ios}) async {
  final uri = Uri.tryParse(ios ? s.iosStoreUrl : s.androidStoreUrl);
  if (uri == null || uri.scheme != 'https') return false;
  return launchUrl(uri, mode: LaunchMode.externalApplication).catchError((Object _) => false);
}

/// Below the lowest version staff allow: the whole app is this screen until the person updates.
class UpdateScreen extends StatefulWidget {
  const UpdateScreen({super.key, required this.settings, this.ios = false});
  final PublicSettings settings;
  final bool ios;

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {
  bool _failed = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = widget.settings;
    return ScenePage(
      scene: ObjectScene('states/welcome'),
      top: [LogoPill(s.siteName)],
      share: 0.5,
      children: [
        Semantics(header: true, child: Text(l.updateForceTitle(s.siteName), style: context.text.headlineMedium)),
        const SizedBox(height: 8),
        Text('${_message(context, s)} ${l.updateForceNote}', style: context.text.bodyLarge?.copyWith(color: context.qj.ink2)),
        const SizedBox(height: 28),
        FilledButton(
          onPressed: () async {
            final opened = await _openStore(s, ios: widget.ios);
            if (mounted) setState(() => _failed = !opened);
          },
          child: Text(l.updateNow),
        ),
        if (_failed) ...[
          const SizedBox(height: 12),
          Text(l.updateStoreFailed, style: context.text.bodyMedium?.copyWith(color: context.qj.ink2)),
        ],
      ],
    );
  }
}

/// Below the newest version: the app works, with a card at the bottom the person can close for this run.
class SoftUpdate extends StatefulWidget {
  const SoftUpdate({super.key, required this.settings, required this.child, this.ios = false});
  final PublicSettings settings;
  final Widget child;
  final bool ios;

  @override
  State<SoftUpdate> createState() => _SoftUpdateState();
}

class _SoftUpdateState extends State<SoftUpdate> {
  bool _closed = false;

  @override
  Widget build(BuildContext context) {
    if (_closed) return widget.child;
    final l = context.l10n;
    return Stack(
      children: [
        widget.child,
        Positioned(
          left: 12,
          right: 12,
          bottom: 0,
          child: SafeArea(
            minimum: const EdgeInsets.only(bottom: 12),
            child: Material(
              elevation: 6,
              borderRadius: BorderRadius.circular(16),
              color: Theme.of(context).colorScheme.surface,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 8, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Semantics(header: true, child: Text(l.updateSoftTitle, style: context.text.titleMedium)),
                    const SizedBox(height: 4),
                    Text(_message(context, widget.settings), style: context.text.bodyMedium),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(onPressed: () => setState(() => _closed = true), child: Text(l.updateLater)),
                        FilledButton(
                          onPressed: () async {
                            await _openStore(widget.settings, ios: widget.ios);
                            if (mounted) setState(() => _closed = true);
                          },
                          child: Text(l.updateNow),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
