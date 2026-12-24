import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/format.dart';
import '../../core/ui/paged_list.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import 'local_job_card.dart';
import 'local_job_form_parts.dart';
import 'my_local_jobs_repository.dart';

/// How many days ahead a day can be agreed (WORK_AHEAD_DAYS in shared).
const _aheadDays = 60;

/// The agreed day between a poster and an interested person, as WorkDay on the web: agree on it (poster only),
/// say how it went, object once. Nothing shows without an agreement unless [agree] says the poster may make one.
class WorkDay extends ConsumerStatefulWidget {
  const WorkDay({super.key, required this.work, this.agree});
  final LocalWork? work;
  final ({int jobId, int interestId})? agree;

  @override
  ConsumerState<WorkDay> createState() => _WorkDayState();
}

class _WorkDayState extends ConsumerState<WorkDay> {
  late LocalWork? _work = widget.work;
  final _text = TextEditingController();

  /// A WorkOutcome being told, or 'object'; null when no form is open.
  String? _open;
  String? _error;
  var _busy = false;

  @override
  void didUpdateWidget(WorkDay old) {
    super.didUpdateWidget(old);
    if (old.work != widget.work) _work = widget.work;
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _show(String? what) => setState(() {
    _open = what;
    _text.clear();
    _error = null;
  });

  Future<void> _run(Future<LocalWork> Function(MyLocalJobsRepository repo) call) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final work = await call(ref.read(myLocalJobsRepositoryProvider));
      if (!mounted) return;
      setState(() {
        _work = work;
        _open = null;
      });
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.fieldErrors.values.expand((m) => m).firstOrNull ?? e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _agree() async {
    final now = DateTime.now();
    final day = await pickDay(
      context,
      null,
      first: DateTime(now.year, now.month, now.day),
      last: now.add(const Duration(days: _aheadDays)),
    );
    final a = widget.agree!;
    if (day != null && mounted) await _run((r) => r.agreeWork(a.jobId, a.interestId, day));
  }

  void _send() {
    final id = _work!.id, what = _open!, text = _text.text.trim();
    _run((r) => what == 'object' ? r.objectWork(id, text) : r.sayWork(id, what, text));
  }

  String _until(DateTime? time) {
    if (time == null) return '';
    final t = time.toLocal();
    return '${Fmt.date(t)}, ${TimeOfDay.fromDateTime(t).format(context)}';
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final w = _work;
    if (w == null && widget.agree == null) return const SizedBox.shrink();
    final say = {'came': l.ljWorkCame, 'no_show': l.ljWorkNoShow, 'not_paid': l.ljWorkNotPaid};
    final about = {'came': l.ljWorkAboutCame, 'no_show': l.ljWorkAboutNoShow, 'not_paid': l.ljWorkAboutNotPaid};
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (w == null) ...[
            OutlinedButton.icon(onPressed: _busy ? null : _agree, icon: const QjIcon(QjIcons.clock, size: 16), label: Text(l.ljWorkAgree)),
            const SizedBox(height: 4),
            Text(l.ljWorkAgreeHint, style: context.text.bodySmall),
          ] else ...[
            Text(l.ljWorkAgreed(w.workOn == null ? '' : Fmt.date(w.workOn!)), style: context.text.titleSmall),
            if (w.theirs case final r?) _Said(l.ljWorkTheySaid(w.otherName, about[r.outcome] ?? ''), r),
            if (w.mine case final r?) _Said(l.ljWorkYouSaid(say[r.outcome] ?? ''), r),
            if (_open == null && w.canSay.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(l.ljWorkHow, style: context.text.bodySmall),
              const SizedBox(height: 4),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final o in w.canSay)
                    if (say[o] case final label?) OutlinedButton(onPressed: () => _show(o), child: Text(label)),
                ],
              ),
            ],
            if (_open == null && w.canObject) TextButton(onPressed: () => _show('object'), child: Text(l.ljWorkWrong)),
          ],
          if (_open case final what?) ...[
            const SizedBox(height: 12),
            TextField(
              controller: _text,
              autofocus: true,
              minLines: 2,
              maxLines: 4,
              maxLength: what == 'object' ? 500 : 300,
              decoration: InputDecoration(
                labelText: what == 'object' ? l.ljWorkWrongLabel : l.ljWorkNote,
                helperText: what == 'object' ? l.ljWorkWrongHint(_until(w?.theirs?.objectUntil)) : say[what],
                helperMaxLines: 4,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                FilledButton(onPressed: _busy ? null : _send, child: Text(l.ljWorkSend)),
                TextButton(onPressed: _busy ? null : () => _show(null), child: Text(l.commonCancel)),
              ],
            ),
          ],
          FieldErrorText(_error),
        ],
      ),
    );
  }
}

/// What one side said, and where that report stands ("the work happened" has nothing to decide).
class _Said extends StatelessWidget {
  const _Said(this.line, this.report);
  final String line;
  final WorkReport report;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final state = switch (report.status) {
      'open' => l.ljWorkOpen,
      'objected' => l.ljWorkObjected,
      'upheld' => l.ljWorkUpheld,
      'overturned' => l.ljWorkOverturned,
      _ => null,
    };
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text([line, if (report.note != null) '“${report.note}”'].join(' '), style: context.text.bodyMedium),
          if (state != null)
            Text([state, if (report.decision != null) l.ljWorkReason(report.decision!)].join(' '), style: context.text.bodySmall),
        ],
      ),
    );
  }
}

/// Jobs the person tapped "I am interested" on, with the agreed day of each (/local-jobs/interested, as on the web).
class InterestedJobsScreen extends ConsumerWidget {
  const InterestedJobsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final size = ref.watch(settingsProvider).localJobsPageSize;
    final repo = ref.watch(myLocalJobsRepositoryProvider);
    return Scaffold(
      appBar: AppBar(
        leading: const BackTo('/account'),
        title: IconTitle(l.ljInterestedJobs, icon: 'account/interested'),
      ),
      body: PagedList<InterestedJob>(
        queryKey: 'interested',
        load: (page) => repo.interestedJobs(page: page, size: size),
        itemBuilder: (context, j) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LocalJobCardTile(j.card),
            WorkDay(work: j.work),
          ],
        ),
        empty: EmptyState(icon: QjIcons.hand, title: l.ljInterestedJobsNone, message: l.ljInterestedJobsHow),
      ),
    );
  }
}
