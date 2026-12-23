import '../../core/config/shared_consts.g.dart';
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/json.dart';
import '../../core/ui/paged_list.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../core/validation/validators.dart';
import '../../l10n/l10n.dart';
import '../ads/ad_card.dart';
import '../auth/session.dart';
import '../jobs/job_card.dart';
import 'alerts_repository.dart';

/// Readable filters of an alert, like the web's describeSearch: "Cars · Indore · “swift”".
String alertSummary(Json q, AlertKind kind, EnumRegistry enums, AppLocalizations l) {
  String title(Object? slug) => '$slug'.split('/').last.split('-').map((w) => w.isEmpty ? w : w[0].toUpperCase() + w.substring(1)).join(' ');
  final parts = [
    if (q['vertical'] is String) enums.label(Enums.vertical, q['vertical'] as String),
    if (q['category'] is String) title(q['category']),
    if (q['city'] is String) q['locality'] is String ? '${title(q['locality'])}, ${title(q['city'])}' : title(q['city']),
    if (q['q'] is String) '“${q['q']}”',
    for (final (key, name) in [('type', Enums.employmentType), ('workMode', Enums.workMode)])
      if (q[key] is List) ...[for (final v in q[key] as List) enums.label(name, '$v')],
  ];
  return parts.isEmpty ? (kind == AlertKind.jobs ? l.alertsAllJobs : l.alertsAllAds) : parts.join(' · ');
}

/// "Create alert" / "Save search" on a search screen: asks for a name and how often, then saves [filters].
/// Guests go to log in and come back to [from].
Future<void> createAlert(BuildContext context, WidgetRef ref, AlertKind kind, Map<String, Object?> filters, {required String from}) async {
  if (ref.read(sessionProvider).value == null) {
    unawaited(context.push(Uri(path: '/auth/login', queryParameters: {'from': from}).toString()));
    return;
  }
  final query = alertQuery(filters);
  final summary = alertSummary(query, kind, ref.read(enumsProvider), context.l10n);
  final picked = await showDialog<(String, String)>(
    context: context,
    builder: (_) => _CreateAlertDialog(kind: kind, name: summary.length > FieldMax.alertName ? summary.substring(0, FieldMax.alertName) : summary),
  );
  if (picked == null || !context.mounted) return;
  final l = context.l10n;
  try {
    await ref.read(alertsRepositoryProvider).create(kind, name: picked.$1, query: query, frequency: picked.$2);
    ref.invalidate(alertsProvider(kind));
    if (context.mounted) showMessage(context, kind == AlertKind.jobs ? l.alertsJobCreated : l.alertsSearchSaved);
  } on ApiException catch (e) {
    if (context.mounted) showMessage(context, e.formMessage);
  }
}

class _CreateAlertDialog extends ConsumerStatefulWidget {
  const _CreateAlertDialog({required this.kind, required this.name});
  final AlertKind kind;
  final String name;

  @override
  ConsumerState<_CreateAlertDialog> createState() => _CreateAlertDialogState();
}

class _CreateAlertDialogState extends ConsumerState<_CreateAlertDialog> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.name);
  var _frequency = 'daily';

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _save() {
    if (_form.currentState!.validate()) Navigator.pop(context, (_name.text.trim(), _frequency));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final options = ref.watch(enumsProvider).options(Enums.alertFrequency);
    return AlertDialog(
      title: Text(widget.kind == AlertKind.jobs ? l.alertsCreateJobTitle : l.alertsSaveSearchTitle),
      content: Form(
        key: _form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.kind == AlertKind.jobs ? l.alertsJobHint : l.alertsAdHint, style: context.text.bodyMedium),
            const SizedBox(height: 16),
            TextFormField(
              controller: _name,
              maxLength: FieldMax.alertName,
              autofocus: true,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _save(),
              validator: (v) => Validators.text(v, l.alertsNameField, max: FieldMax.alertName),
              decoration: InputDecoration(labelText: l.alertsNameLabel),
            ),
            const SizedBox(height: 8),
            Text(l.alertsHowOftenLabel, style: context.text.titleSmall),
            const SizedBox(height: 8),
            if (options.isNotEmpty)
              SegmentedButton<String>(
                segments: [for (final o in options) ButtonSegment(value: o.value, label: Text(o.label))],
                selected: {_frequency},
                showSelectedIcon: false,
                onSelectionChanged: (s) => setState(() => _frequency = s.first),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.commonCancel)),
        FilledButton(onPressed: _save, child: Text(l.commonSave)),
      ],
    );
  }
}

/// Job alerts (`/employee/alerts`, seekers) and saved ad searches (`/saved/searches`): each with its filters,
/// how often, on/off and delete. Tapping one shows what it finds now.
class AlertsScreen extends ConsumerWidget {
  const AlertsScreen({super.key, required this.kind});
  final AlertKind kind;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final jobs = kind == AlertKind.jobs;
    final me = ref.watch(sessionProvider).value;
    final search = jobs ? '/jobs' : '/ads';
    void find() => context.go(search);

    final Widget body;
    if (jobs && !(me?.isSeeker ?? false)) {
      // the API's job-alert routes are for job seekers only (403 for others)
      body = EmptyState(icon: QjIcons.user, title: l.alertsForSeekers, message: l.alertsForSeekersBody);
    } else {
      body = AsyncBody<List<SavedAlert>>(
        value: ref.watch(alertsProvider(kind)),
        onRetry: () => ref.invalidate(alertsProvider(kind)),
        data: (list) => list.isEmpty
            ? EmptyState(
                icon: jobs ? QjIcons.bell : QjIcons.search,
                title: jobs ? l.alertsJobEmpty : l.alertsAdEmpty,
                message: jobs ? l.alertsJobEmptyBody : l.alertsAdEmptyBody,
                action: FilledButton(onPressed: find, child: Text(jobs ? l.jobsFindJobs : l.alertsSearchAds)),
              )
            : RefreshIndicator(
                onRefresh: () => ref.refresh(alertsProvider(kind).future),
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  itemCount: list.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (_, i) => _AlertTile(key: ValueKey('alert-${list[i].id}'), kind: kind, alert: list[i]),
                ),
              ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: l.commonBack,
          onPressed: () => context.canPop() ? context.pop() : context.go('/account'),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
        title: Text(jobs ? l.alertsJobTitle : l.alertsAdTitle),
      ),
      body: body,
    );
  }
}

class _AlertTile extends ConsumerStatefulWidget {
  const _AlertTile({super.key, required this.kind, required this.alert});
  final AlertKind kind;
  final SavedAlert alert;

  @override
  ConsumerState<_AlertTile> createState() => _AlertTileState();
}

class _AlertTileState extends ConsumerState<_AlertTile> {
  late var _active = widget.alert.active;
  late var _frequency = widget.alert.frequency;
  var _busy = false;

  /// Shows the change at once and puts it back if the API refuses it, as the web row does.
  Future<void> _patch(Json change, VoidCallback undo) async {
    setState(() => _busy = true);
    try {
      await ref.read(alertsRepositoryProvider).update(widget.kind, widget.alert.id, change);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(undo);
      showMessage(context, e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _delete() async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.alertsDeleteQ(widget.alert.name)),
        content: Text(l.alertsDeleteBody),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l.jobsKeepIt)),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: context.qj.rose),
            onPressed: () => Navigator.pop(context, true),
            child: Text(l.commonDelete),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _busy = true);
    try {
      await ref.read(alertsRepositoryProvider).delete(widget.kind, widget.alert.id);
      if (!mounted) return;
      showMessage(context, l.alertsDeleted);
      ref.invalidate(alertsProvider(widget.kind));
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showMessage(context, e.formMessage);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.qj;
    final a = widget.alert;
    final enums = ref.watch(enumsProvider);
    final when = a.lastSentAt != null
        ? l.alertsLastSent(Fmt.date(a.lastSentAt!))
        : a.createdAt != null
        ? l.alertsSavedOn(Fmt.date(a.createdAt!))
        : null;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('${widget.kind.path}/${a.id}', extra: a.name),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 8, 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(color: c.cobalt50, shape: BoxShape.circle),
                    alignment: Alignment.center,
                    child: QjIcon(widget.kind == AlertKind.jobs ? QjIcons.brief : QjIcons.search, size: 20, color: c.cobalt),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          a.name,
                          style: context.text.titleSmall?.copyWith(fontWeight: FontWeight.w700, color: c.ink),
                        ),
                        const SizedBox(height: 2),
                        Text(alertSummary(a.query, widget.kind, enums, l), style: context.text.bodyMedium?.copyWith(color: c.ink2)),
                        if (when != null) ...[const SizedBox(height: 2), Text(when, style: context.text.bodySmall?.copyWith(color: c.ink3))],
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const SizedBox(width: 52),
                  DropdownButton<String>(
                    value: _frequency,
                    underline: const SizedBox.shrink(),
                    onChanged: _busy || !_active
                        ? null
                        : (v) {
                            if (v == null || v == _frequency) return;
                            final was = _frequency;
                            setState(() => _frequency = v);
                            _patch({'frequency': v}, () => _frequency = was);
                          },
                    items: [
                      for (final o in enums.options(Enums.alertFrequency)) DropdownMenuItem(value: o.value, child: Text(o.label)),
                      // a value this build does not know still shows, so the dropdown never fails
                      if (!enums.options(Enums.alertFrequency).any((o) => o.value == _frequency))
                        DropdownMenuItem(value: _frequency, child: Text(enums.label(Enums.alertFrequency, _frequency))),
                    ],
                  ),
                  const Spacer(),
                  Semantics(
                    label: l.alertsOnFor(a.name),
                    child: Switch(
                      value: _active,
                      onChanged: _busy
                          ? null
                          : (v) {
                              setState(() => _active = v);
                              _patch({'active': v}, () => _active = !v);
                            },
                    ),
                  ),
                  IconButton(
                    tooltip: l.alertsDelete(a.name),
                    onPressed: _busy ? null : _delete,
                    icon: QjIcon(QjIcons.trash, size: 18, color: c.ink2),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// What one alert finds now (`/employee/alerts/<id>`, `/saved/searches/<id>`), newest first.
class AlertMatchesScreen extends ConsumerWidget {
  const AlertMatchesScreen({super.key, required this.kind, required this.id, this.name});
  final AlertKind kind;
  final int id;

  /// The alert's name, passed along from the list; a deep link shows a plain title.
  final String? name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final s = ref.watch(settingsProvider);
    final repo = ref.watch(alertsRepositoryProvider);
    final jobs = kind == AlertKind.jobs;
    final empty = EmptyState(icon: QjIcons.search, title: l.alertsNoMatches, message: l.alertsNoMatchesBody);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: l.commonBack,
          onPressed: () => context.canPop() ? context.pop() : context.go(kind.path),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
        title: Text(name ?? (jobs ? l.alertsJobMatches : l.alertsAdMatches)),
      ),
      body: jobs
          ? PagedList(
              queryKey: ('alert-jobs', id),
              load: (page) => repo.jobs(id, page: page, size: s.jobsPageSize),
              itemBuilder: (_, job) => JobCardTile(job),
              empty: empty,
            )
          : PagedList(
              queryKey: ('alert-ads', id),
              load: (page) => repo.ads(id, page: page, size: s.listingsPageSize),
              itemBuilder: (_, ad) => AdRowTile(ad),
              empty: empty,
            ),
    );
  }
}
