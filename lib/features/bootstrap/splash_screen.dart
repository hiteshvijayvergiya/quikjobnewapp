import 'package:material_ui/material_ui.dart';

import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../l10n/l10n.dart';

/// Shown while enum labels, public settings and the session load (the router holds every route until then).
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.qj.bg,
    body: Center(
      child: Semantics(
        label: context.l10n.commonLoading,
        child: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            QjLogoMark(size: 88, tile: true),
            SizedBox(height: 32),
            SizedBox.square(dimension: 24, child: CircularProgressIndicator(strokeWidth: 2.5)),
          ],
        ),
      ),
    ),
  );
}

/// general.maintenance is on: the API is closed to everyone but staff.
class MaintenanceScreen extends StatelessWidget {
  const MaintenanceScreen({super.key, required this.siteName, required this.onRetry});
  final String siteName;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const QjLogoMark(size: 64, tile: true),
              const SizedBox(height: 24),
              Text(context.l10n.maintTitle(siteName), style: context.text.headlineSmall, textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text(context.l10n.commonMaintenance, style: context.text.bodyMedium, textAlign: TextAlign.center),
              const SizedBox(height: 24),
              OutlinedButton(onPressed: onRetry, child: Text(context.l10n.commonTryAgain)),
            ],
          ),
        ),
      ),
    ),
  );
}
