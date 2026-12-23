import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../auth/session.dart';
import 'account_repository.dart';
import 'account_widgets.dart';
import '../../l10n/l10n.dart';

/// /account/sessions: every device signed in, newest first, with "Log out" per device, for all other devices,
/// and everywhere (web SessionList). Each asks first.
class SessionsScreen extends ConsumerStatefulWidget {
  const SessionsScreen({super.key});

  @override
  ConsumerState<SessionsScreen> createState() => _SessionsScreenState();
}

class _SessionsScreenState extends ConsumerState<SessionsScreen> {
  /// The session id being ended, or 0 for "all other devices" / "everywhere".
  int? _busy;
  String? _error;
  String? _done;

  Future<void> _run({required int key, required String title, required String text, required Future<String?> Function() call}) async {
    final ok = await confirmAction(context, title: title, text: text, ok: context.l10n.accLogOut);
    if (!ok || !mounted) return;
    setState(() {
      _busy = key;
      _error = null;
      _done = null;
    });
    try {
      final done = await call();
      if (!mounted) return;
      if (done == null) return; // this device was signed out: the call already left the page
      setState(() => _done = done);
      ref.invalidate(accountSessionsProvider);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  /// Ends this device's own session here too, then goes home.
  Future<void> _signedOutHere() async {
    await ref.read(sessionProvider.notifier).expired();
    if (!mounted) return;
    context.go('/');
    showMessage(context, context.l10n.accLoggedOutHere);
  }

  void _endOne(AccountSession s, String label) => _run(
    key: s.id,
    title: s.current ? context.l10n.accLogOutThisDeviceQ : context.l10n.accLogOutDeviceQ(label),
    text: context.l10n.accLogOutOneBody,
    call: () async {
      final current = await ref.read(accountRepositoryProvider).revokeSession(s.id);
      if (current) {
        await _signedOutHere();
        return null;
      }
      return mounted ? context.l10n.accDeviceLoggedOut : null;
    },
  );

  void _endOthers(int others) => _run(
    key: 0,
    title: context.l10n.accLogOutOthersQ(others),
    text: context.l10n.accLogOutOthersBody,
    call: () async {
      await ref.read(accountRepositoryProvider).revokeOtherSessions();
      return mounted ? context.l10n.accLoggedOutOthersDone : null;
    },
  );

  void _endAll() => _run(
    key: 0,
    title: context.l10n.accLogOutEverywhereQ,
    text: context.l10n.accLogOutEverywhereBody,
    call: () async {
      await ref.read(accountRepositoryProvider).revokeOtherSessions();
      // the normal sign-out ends this device's session on the server
      await ref.read(sessionProvider.notifier).logout();
      if (mounted) {
        context.go('/');
        showMessage(context, context.l10n.accLoggedOutEverywhere);
      }
      return null;
    },
  );

  @override
  Widget build(BuildContext context) {
    final sessions = ref.watch(accountSessionsProvider);
    final enums = ref.watch(enumsProvider);
    return AccountPage(
      title: context.l10n.accountSessions,
      icon: 'sessions',
      body: KeepData(
        value: sessions,
        onRetry: () => ref.invalidate(accountSessionsProvider),
        data: (list) {
          final others = list.where((s) => !s.current).length;
          return RefreshIndicator(
            onRefresh: () => ref.refresh(accountSessionsProvider.future),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                PageIntro(context.l10n.accSessionsIntro),
                if (_error != null) FormErrorBanner(_error),
                if (_done != null) Callout(title: _done!),
                Card(
                  child: Column(
                    children: [
                      for (final s in list)
                        _SessionRow(
                          session: s,
                          clientLabel: enums.label(Enums.clientKind, s.client),
                          busy: _busy == s.id,
                          enabled: _busy == null,
                          onLogout: _endOne,
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                if (others > 0)
                  OutlinedButton.icon(
                    onPressed: _busy == null ? () => _endOthers(others) : null,
                    icon: const QjIcon(QjIcons.logout, size: 16),
                    label: Text(context.l10n.accLogOutAllOthers),
                  ),
                TextButton.icon(
                  style: TextButton.styleFrom(foregroundColor: context.qj.rose),
                  onPressed: _busy == null ? _endAll : null,
                  icon: QjIcon(QjIcons.logout, size: 16, color: context.qj.rose),
                  label: Text(context.l10n.accLogOutEverywhere),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SessionRow extends StatelessWidget {
  const _SessionRow({required this.session, required this.clientLabel, required this.busy, required this.enabled, required this.onLogout});
  final AccountSession session;
  final String clientLabel;
  final bool busy, enabled;
  final void Function(AccountSession s, String label) onLogout;

  @override
  Widget build(BuildContext context) {
    final s = session;
    final label = deviceLabel(s, clientLabel);
    final seen = s.current ? context.l10n.accActiveNow : context.l10n.accLastUsed(Fmt.ago(s.lastSeenAt));
    return ListTile(
      leading: QjIcon(s.isPhone ? QjIcons.phone : QjIcons.monitor, size: 20, color: context.qj.cobalt),
      title: Wrap(
        spacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(label, style: context.text.titleSmall),
          if (s.current) Tag(context.l10n.accThisDevice, tone: TagTone.good),
        ],
      ),
      subtitle: Text('$clientLabel · $seen${s.ip == null ? '' : ' · ${s.ip}'}'),
      trailing: busy
          ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))
          : IconButton(
              tooltip: context.l10n.accLogOutDevice(label),
              onPressed: enabled ? () => onLogout(s, label) : null,
              icon: const QjIcon(QjIcons.logout, size: 18),
            ),
    );
  }
}
