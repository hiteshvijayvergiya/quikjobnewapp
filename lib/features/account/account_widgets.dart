import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';

/// The frame of an account page (web .acc-main on a phone): app bar with back to the Account tab, then the page.
class AccountPage extends StatelessWidget {
  const AccountPage({super.key, required this.title, required this.icon, required this.body, this.bottom});

  /// [icon] is its 3D picture in assets/images/account.
  final String title, icon;
  final Widget body;
  final PreferredSizeWidget? bottom;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: IconTitle(title, icon: 'account/$icon'),
      automaticallyImplyLeading: false,
      // a deep link has nothing to pop back to: go to the Account tab instead
      leading: const BackTo('/account'),
      bottom: bottom,
    ),
    // forms do not stretch over a whole tablet
    body: SafeArea(
      top: false,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 760), child: body),
      ),
    ),
  );
}

/// The muted line under a page's title (web .acc-head p).
class PageIntro extends StatelessWidget {
  const PageIntro(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Text(text, style: context.text.bodyMedium?.copyWith(color: context.qj.ink2)),
  );
}

/// A titled panel (web .panel.set-sec).
class SettingsSection extends StatelessWidget {
  const SettingsSection({super.key, required this.title, required this.icon, required this.children, this.danger = false});
  final String title, icon;
  final List<Widget> children;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: danger
          ? RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(QjRadius.lg),
              side: BorderSide(color: c.rose.withValues(alpha: .4)),
            )
          : null,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                QjIcon(icon, size: 20, color: danger ? c.rose : c.cobalt),
                const SizedBox(width: 8),
                Expanded(
                  child: Semantics(header: true, child: Text(title, style: context.text.titleMedium)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }
}

enum CalloutTone { ok, warn }

/// A green or amber note (web FormAlert tone ok, .callout.warn). Errors use FormErrorBanner.
class Callout extends StatelessWidget {
  const Callout({super.key, required this.title, this.text, this.tone = CalloutTone.ok});
  final String title;
  final String? text;
  final CalloutTone tone;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    final (bg, fg, icon) = tone == CalloutTone.ok ? (c.mint50, c.mintInk, QjIcons.checkCircle) : (c.marigold50, c.ink, QjIcons.alert);
    return Semantics(
      liveRegion: true,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(QjRadius.md)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            QjIcon(icon, size: 18, color: fg),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: context.text.titleSmall?.copyWith(color: fg)),
                  if (text != null) ...[const SizedBox(height: 2), Text(text!, style: context.text.bodyMedium)],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Asks before a destructive step. True only when the person chose [ok].
Future<bool> confirmAction(BuildContext context, {required String title, required String text, required String ok, bool danger = false}) async {
  final yes = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(text),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: Text(context.l10n.commonCancel)),
        FilledButton(
          style: danger ? FilledButton.styleFrom(backgroundColor: context.qj.rose) : null,
          onPressed: () => Navigator.pop(context, true),
          child: Text(ok),
        ),
      ],
    ),
  );
  return yes == true;
}

/// Like AsyncBody, but a reload (after a save) keeps showing the last data instead of a spinner, so forms on the
/// page keep what was typed.
class KeepData<T> extends StatelessWidget {
  const KeepData({super.key, required this.value, required this.data, required this.onRetry});
  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final v = value;
    if (v.hasValue) return data(v.value as T);
    return AsyncBody(value: v, data: data, onRetry: onRetry);
  }
}
