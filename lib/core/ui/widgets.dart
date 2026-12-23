import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../api/api_error.dart';
import 'qj_icon.dart';
import 'theme.dart';
import '../../l10n/l10n.dart';

/// The message for any error a screen catches: API errors carry their own, anything else is ours.
String errorText(Object error) => error is ApiException ? error.formMessage : appL10n.commonSomethingWrong;

/// Loading, error (with retry) and data for one AsyncValue, the same on every screen.
class AsyncBody<T> extends StatelessWidget {
  const AsyncBody({super.key, required this.value, required this.data, required this.onRetry});

  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => switch (value) {
    AsyncData(:final value) => data(value),
    AsyncError(:final error) => ErrorState(error: error, onRetry: onRetry),
    _ => const LoadingState(),
  };
}

class LoadingState extends StatelessWidget {
  const LoadingState({super.key, this.label});
  final String? label;

  @override
  Widget build(BuildContext context) => Center(
    child: Semantics(
      label: label ?? context.l10n.commonLoading,
      child: const SizedBox.square(dimension: 32, child: CircularProgressIndicator(strokeWidth: 3)),
    ),
  );
}

class ErrorState extends StatelessWidget {
  const ErrorState({super.key, required this.error, required this.onRetry});
  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final offline = error is ApiException && (error as ApiException).isNetwork;
    return EmptyState(
      icon: offline ? QjIcons.wifiOff : QjIcons.alert,
      title: offline ? context.l10n.commonOffline : context.l10n.commonCouldNotLoad,
      message: errorText(error),
      action: OutlinedButton.icon(onPressed: onRetry, icon: const QjIcon(QjIcons.refresh, size: 16), label: Text(context.l10n.commonTryAgain)),
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.icon, required this.title, this.message, this.action});
  final String icon;
  final String title;
  final String? message;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(color: context.qj.cobalt50, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: QjIcon(icon, size: 28, color: context.qj.cobalt),
          ),
          const SizedBox(height: 16),
          Text(title, style: context.text.titleMedium, textAlign: TextAlign.center),
          if (message != null) ...[const SizedBox(height: 6), Text(message!, style: context.text.bodyMedium, textAlign: TextAlign.center)],
          if (action != null) ...[const SizedBox(height: 16), action!],
        ],
      ),
    ),
  );
}

/// A full-width primary button that shows a spinner and blocks taps while [busy].
class BusyButton extends StatelessWidget {
  const BusyButton({super.key, required this.label, required this.onPressed, this.busy = false, this.busyLabel});
  final String label;
  final String? busyLabel;
  final VoidCallback? onPressed;
  final bool busy;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: FilledButton(
      onPressed: busy ? null : onPressed,
      child: busy
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2, color: QjTokensLight.onSky)),
                const SizedBox(width: 10),
                Text(busyLabel ?? label),
              ],
            )
          : Text(label),
    ),
  );
}

/// The red box at the top of a form for an error that is not about one field.
class FormErrorBanner extends StatelessWidget {
  const FormErrorBanner(this.message, {super.key});
  final String? message;

  @override
  Widget build(BuildContext context) {
    if (message == null) return const SizedBox.shrink();
    return Semantics(
      liveRegion: true,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: context.qj.rose50, borderRadius: BorderRadius.circular(QjRadius.md)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            QjIcon(QjIcons.alert, size: 18, color: context.qj.rose),
            const SizedBox(width: 10),
            Expanded(
              child: Text(message!, style: context.text.bodyMedium?.copyWith(color: context.qj.roseInk)),
            ),
          ],
        ),
      ),
    );
  }
}

/// A small rounded label (Verified, Owner, Full time...).
class Tag extends StatelessWidget {
  const Tag(this.label, {super.key, this.icon, this.tone = TagTone.neutral});
  final String label;
  final String? icon;
  final TagTone tone;

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    final (bg, fg) = switch (tone) {
      TagTone.neutral => (c.surface2, c.ink2),
      TagTone.brand => (c.cobalt50, c.cobalt),
      TagTone.good => (c.mint50, c.mint),
      TagTone.warn => (c.marigold50, c.ink),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(QjRadius.pill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[QjIcon(icon!, size: 14, color: fg), const SizedBox(width: 4)],
          Text(label, style: context.text.labelMedium?.copyWith(color: fg)),
        ],
      ),
    );
  }
}

enum TagTone { neutral, brand, good, warn }

/// Title row above a block, with an optional "See all" link.
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.actionLabel, this.onAction});
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.fromSTEB(20, 24, 12, 10),
    child: Row(
      children: [
        Expanded(
          child: Semantics(header: true, child: Text(title, style: context.text.headlineSmall)),
        ),
        if (actionLabel != null)
          TextButton(
            onPressed: onAction,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(actionLabel!),
                const SizedBox(width: 4),
                QjIcon(QjIcons.arrowR, size: 16, color: context.qj.cobalt),
              ],
            ),
          ),
      ],
    ),
  );
}

/// Shows a short message at the bottom of the screen.
void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// A search box's clear button that only shows while the box has text.
class ClearIfText extends StatelessWidget {
  const ClearIfText({super.key, required this.controller, required this.child});

  final TextEditingController controller;
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      ListenableBuilder(listenable: controller, builder: (context, _) => controller.text.isEmpty ? const SizedBox.shrink() : child);
}
