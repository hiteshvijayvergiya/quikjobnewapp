import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/format.dart';
import '../../core/json.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import 'account_widgets.dart';

/// One passkey or linked Google / LinkedIn account (SignInMethods in shared/src/schemas/sign-in.ts).
class SignInMethod {
  const SignInMethod({required this.id, required this.title, required this.detail, required this.lastUsedAt});
  final int id;
  final String title;
  final String detail;
  final DateTime? lastUsedAt;
}

typedef SignInMethods = ({List<SignInMethod> passkeys, List<SignInMethod> linked});

final signInMethodsProvider = FutureProvider.autoDispose<SignInMethods>((ref) async {
  final data = (await ref.watch(apiProvider).get('/v1/me/sign-in-methods')).map;
  return (
    passkeys: [
      for (final p in data.objs('passkeys'))
        SignInMethod(id: p.integer('id'), title: p.str('name'), detail: p.flag('synced') ? 'synced' : 'device', lastUsedAt: p.time('lastUsedAt')),
    ],
    linked: [
      for (final o in data.objs('linked'))
        SignInMethod(id: o.integer('id'), title: o.str('provider') == 'google' ? 'Google' : 'LinkedIn', detail: o.strOr('email') ?? '', lastUsedAt: o.time('lastUsedAt')),
    ],
  );
});

/// /account/sign-in (web: the same page): rename or remove passkeys and remove linked Google or LinkedIn accounts.
/// Passkeys are added on the website, where the browser makes them.
class SignInMethodsScreen extends ConsumerStatefulWidget {
  const SignInMethodsScreen({super.key});

  @override
  ConsumerState<SignInMethodsScreen> createState() => _SignInMethodsScreenState();
}

class _SignInMethodsScreenState extends ConsumerState<SignInMethodsScreen> {
  String? _busy;
  String? _error;

  Future<void> _run(String key, Future<void> Function() call) async {
    setState(() {
      _busy = key;
      _error = null;
    });
    try {
      await call();
      ref.invalidate(signInMethodsProvider);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  Future<void> _remove(String key, String name, String path) async {
    final l = context.l10n;
    final ok = await confirmAction(context, title: l.sigRemoveQ(name), text: l.sigRemoveBody, ok: l.sigRemove, danger: true);
    if (ok && mounted) await _run(key, () => ref.read(apiProvider).delete(path));
  }

  Future<void> _rename(SignInMethod p) async {
    final name = await showDialog<String>(context: context, builder: (_) => _RenameDialog(initial: p.title));
    if (name == null || name.trim().isEmpty || !mounted) return;
    await _run('p${p.id}', () => ref.read(apiProvider).patch('/v1/me/passkeys/${p.id}', {'name': name.trim()}));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final methods = ref.watch(signInMethodsProvider);
    String used(SignInMethod m) => m.lastUsedAt == null ? l.sigNeverUsed : l.accLastUsed(Fmt.ago(m.lastUsedAt));
    return AccountPage(
      title: l.sigTitle,
      icon: 'password',
      body: KeepData(
        value: methods,
        onRetry: () => ref.invalidate(signInMethodsProvider),
        data: (m) => RefreshIndicator(
          onRefresh: () => ref.refresh(signInMethodsProvider.future),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              PageIntro(l.sigIntro),
              if (_error != null) FormErrorBanner(_error),
              _Heading(l.sigPasskeys, l.sigPasskeysNote),
              Card(
                child: Column(
                  children: [
                    if (m.passkeys.isEmpty) ListTile(title: Text(l.sigNoPasskeys)),
                    for (final p in m.passkeys)
                      ListTile(
                        leading: QjIcon(QjIcons.finger, size: 20, color: context.qj.cobalt),
                        title: Text(p.title, style: context.text.titleSmall),
                        subtitle: Text('${p.detail == 'synced' ? l.sigSynced : l.sigOneDevice} · ${used(p)}'),
                        trailing: _busy == 'p${p.id}'
                            ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))
                            : Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(tooltip: l.sigRename, onPressed: _busy == null ? () => _rename(p) : null, icon: const QjIcon(QjIcons.edit, size: 18)),
                                  IconButton(
                                    tooltip: l.sigRemove,
                                    onPressed: _busy == null ? () => _remove('p${p.id}', p.title, '/v1/me/passkeys/${p.id}') : null,
                                    icon: QjIcon(QjIcons.trash, size: 18, color: context.qj.rose),
                                  ),
                                ],
                              ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _Heading(l.sigLinked, null),
              Card(
                child: Column(
                  children: [
                    if (m.linked.isEmpty) ListTile(title: Text(l.sigNoLinked)),
                    for (final o in m.linked)
                      ListTile(
                        leading: QjIcon(QjIcons.link, size: 20, color: context.qj.cobalt),
                        title: Text(o.title, style: context.text.titleSmall),
                        subtitle: Text([if (o.detail.isNotEmpty) o.detail, used(o)].join(' · ')),
                        trailing: _busy == 'o${o.id}'
                            ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))
                            : IconButton(
                                tooltip: l.sigRemove,
                                onPressed: _busy == null ? () => _remove('o${o.id}', o.title, '/v1/me/oauth/${o.id}') : null,
                                icon: QjIcon(QjIcons.trash, size: 18, color: context.qj.rose),
                              ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.title, this.text);
  final String title;
  final String? text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 8, 4, 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(header: true, child: Text(title, style: context.text.titleMedium)),
        if (text != null) Text(text!, style: context.text.bodySmall?.copyWith(color: context.qj.ink3)),
      ],
    ),
  );
}

class _RenameDialog extends StatefulWidget {
  const _RenameDialog({required this.initial});
  final String initial;

  @override
  State<_RenameDialog> createState() => _RenameDialogState();
}

class _RenameDialogState extends State<_RenameDialog> {
  late final _name = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      title: Text(l.sigRename),
      content: TextField(controller: _name, autofocus: true, maxLength: 60, decoration: InputDecoration(labelText: l.sigNewName)),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l.commonCancel)),
        FilledButton(onPressed: () => Navigator.of(context).pop(_name.text), child: Text(l.commonSave)),
      ],
    );
  }
}
