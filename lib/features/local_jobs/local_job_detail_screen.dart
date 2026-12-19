import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../chats/chat_start.dart';
import 'local_job_card.dart';
import 'local_jobs_repository.dart';

/// One local job (prototype #/local/:id, web `/local-jobs/post/<slug>`): pay, facts, the work, the poster,
/// and a sticky bar with call, WhatsApp and "I am interested". The number stays hidden until a tap reveals it.
class LocalJobDetailScreen extends ConsumerWidget {
  const LocalJobDetailScreen({super.key, required this.slug});
  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final job = ref.watch(localJobDetailProvider(slug));
    final d = job.value;
    final worker = d != null && !d.isOwner && !d.preview;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => context.canPop() ? context.pop() : context.go('/local-jobs'),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
        actions: [
          if (worker && d.reportReasons.isNotEmpty)
            IconButton(tooltip: 'Report this job', onPressed: () => _report(context, d), icon: const QjIcon(QjIcons.flag, size: 20)),
        ],
      ),
      body: AsyncBody<LocalJobDetail>(value: job, onRetry: () => ref.invalidate(localJobDetailProvider(slug)), data: (d) => _Body(d)),
      bottomNavigationBar: worker && d.card.live ? _ContactBar(d) : null,
    );
  }

  Future<void> _report(BuildContext context, LocalJobDetail d) async {
    final sent = await showModalBottomSheet<bool>(context: context, isScrollControlled: true, showDragHandle: true, builder: (_) => _ReportSheet(d));
    if (sent == true && context.mounted) showMessage(context, 'Thanks. Our team checks reported jobs and removes the ones that break the rules.');
  }
}

/// Sends the person to sign in when the API says they must, then back to this post.
void _toLogin(BuildContext context, String slug) => context.push(Uri(path: '/auth/login', queryParameters: {'from': localJobPath(slug)}).toString());

/// A friendly line for a failed worker tap (as ljErrorMessage on the web); the API's own words where they say what to do.
String _tapError(ApiException e, {required bool contact}) => switch (e.code) {
  ApiErrorCode.notFound => 'This job is not open any more. See the similar jobs below.',
  ApiErrorCode.badState when contact => 'This poster has not shared a number. Tap "I am interested" and they can call you.',
  ApiErrorCode.conflict when !contact => 'You already showed interest. The poster has your number.',
  ApiErrorCode.forbidden => 'Your account cannot do this right now. Contact support if this looks wrong.',
  _ => e.formMessage,
};

class _Body extends ConsumerWidget {
  const _Body(this.d);
  final LocalJobDetail d;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final c = context.qj;
    final j = d.card;
    final facts = <(String, String, String)>[
      (QjIcons.rupee, 'Paid', enums.label(Enums.localJobPayPeriod, j.pay.period)),
      if (j.shifts.isNotEmpty) (QjIcons.clock, 'Shift', j.shifts.map((s) => enums.label(Enums.localJobShift, s)).join(', ')),
      (QjIcons.users, j.seeking ? 'Workers' : 'Openings', '${j.vacancies}'),
      if (j.startsOn != null) (QjIcons.cal, 'Starts', Fmt.date(j.startsOn!)),
      for (final x in d.details) (QjIcons.info, x.label, x.display),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      children: [
        if (d.isOwner || d.preview)
          _Note(
            icon: QjIcons.eyeOff,
            text: d.isOwner
                ? 'This is your post (${enums.label(Enums.localJobStatus, j.status)}). Workers see it like this.'
                : 'Staff preview: ${enums.label(Enums.localJobStatus, j.status)}. This post is not public.',
          )
        else if (!j.live)
          _Note(
            icon: j.status == 'closed' ? QjIcons.checkCircle : QjIcons.clock,
            text: j.status == 'closed'
                ? 'Filled${d.closedAt == null ? '' : ' on ${Fmt.date(d.closedAt!)}'}. The poster is not taking calls for it any more.'
                : 'This post is ${enums.label(Enums.localJobStatus, j.status).toLowerCase()}. The poster is not taking calls for it any more.',
          ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LocalJobBadge(j, size: 52),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(header: true, child: Text(j.title, style: context.text.headlineSmall)),
                  const SizedBox(height: 4),
                  Text(j.posterName, style: context.text.bodyMedium),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            Tag(enums.label(Enums.localJobPostType, j.postType), tone: j.seeking ? TagTone.warn : TagTone.brand),
            if (j.urgent && j.live) const Tag('Urgent', icon: QjIcons.zap, tone: TagTone.warn),
            if (j.verifiedPoster) const Tag('Verified number', icon: QjIcons.shield, tone: TagTone.good),
          ],
        ),
        const SizedBox(height: 16),
        Text(payText(j.pay, enums), style: context.text.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 6),
        Text(
          [
            if (j.place.isNotEmpty) j.place,
            if (j.publishedAt != null) 'Posted ${Fmt.ago(j.publishedAt)}',
            '${d.viewsCount} ${d.viewsCount == 1 ? 'view' : 'views'}',
          ].join(' · '),
          style: context.text.bodySmall,
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: [
                for (final (icon, label, value) in facts)
                  ListTile(
                    dense: true,
                    leading: QjIcon(icon, size: 20, color: c.cobalt),
                    title: Text(label, style: context.text.bodySmall),
                    subtitle: Text(value, style: context.text.titleSmall),
                  ),
              ],
            ),
          ),
        ),
        _Heading(j.seeking ? 'About the worker' : 'About the work'),
        Text(d.description, style: context.text.bodyLarge?.copyWith(color: c.ink2)),
        if (j.place.isNotEmpty) ...[
          const _Heading('Location'),
          Text('${j.place} · the exact address is shared on the call', style: context.text.bodyMedium),
        ],
        const _Heading('Posted by'),
        Card(
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: LocalJobBadge(j, size: 40),
            title: Text(d.poster.name, style: context.text.titleSmall),
            subtitle: Text(
              [
                d.poster.phoneVerified ? 'Mobile verified' : 'Mobile not verified',
                if (d.poster.memberSince != null) 'Member since ${d.poster.memberSince!.year}',
                '${d.poster.activePosts} live ${d.poster.activePosts == 1 ? 'post' : 'posts'}',
              ].join(' · '),
              style: context.text.bodySmall,
            ),
          ),
        ),
        if (d.expiresAt != null && j.live) ...[
          const SizedBox(height: 8),
          Text('Open until ${Fmt.date(d.expiresAt!)}', style: context.text.bodySmall),
        ],
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: c.mint50, borderRadius: BorderRadius.circular(QjRadius.md)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              QjIcon(QjIcons.shield, size: 18, color: c.mint),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Stay safe: meet at the workplace in daylight. Never pay a fee, deposit or uniform charge to get a job. '
                  '${ref.watch(settingsProvider).siteName} never asks for an OTP.',
                  style: context.text.bodySmall?.copyWith(color: c.ink2),
                ),
              ),
            ],
          ),
        ),
        if (d.similar.isNotEmpty) ...[
          const _Heading('Similar jobs near you'),
          for (final s in d.similar) Padding(padding: const EdgeInsets.only(bottom: 12), child: LocalJobCardTile(s)),
        ],
      ],
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.icon, required this.text});
  final String icon, text;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    child: Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: context.qj.marigold50, borderRadius: BorderRadius.circular(QjRadius.md)),
      child: Row(
        children: [
          QjIcon(icon, size: 18, color: context.qj.ink),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: context.text.bodyMedium?.copyWith(color: context.qj.ink)),
          ),
        ],
      ),
    ),
  );
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 24, bottom: 10),
    child: Semantics(header: true, child: Text(text, style: context.text.titleLarge)),
  );
}

class _ContactBar extends ConsumerStatefulWidget {
  const _ContactBar(this.d);
  final LocalJobDetail d;

  @override
  ConsumerState<_ContactBar> createState() => _ContactBarState();
}

class _ContactBarState extends ConsumerState<_ContactBar> {
  LocalJobContact? _contact;
  String? _busy;
  var _interested = false;

  LocalJobCard get _job => widget.d.card;

  /// The first line in WhatsApp, as on the web, so the worker only taps send.
  String get _greeting {
    final site = ref.read(settingsProvider).siteName;
    return _job.seeking
        ? 'Namaste 🙏, $site par aapki post dekhi: ${_job.title}. Kya aap kaam ke liye free hain?'
        : 'Namaste 🙏, mujhe $site par ye naukri chahiye: ${_job.title}.';
  }

  Future<void> _reach(String via) async {
    if (_contact == null) {
      setState(() => _busy = via);
      try {
        _contact = await ref.read(localJobsRepositoryProvider).contact(_job.id, via);
      } on ApiException catch (e) {
        if (!mounted) return;
        if (e.code == ApiErrorCode.unauthenticated) return _toLogin(context, _job.slug);
        return showMessage(context, _tapError(e, contact: true));
      } finally {
        if (mounted) setState(() => _busy = null);
      }
      ref.read(trackerProvider).track('contact_click', {
        'id': _job.id,
        'via': via,
        'vertical': 'local_jobs',
        'category': _job.categorySlug,
        'city': _job.citySlug,
      });
    }
    final contact = _contact!;
    final wa = Uri.parse(contact.whatsappUrl);
    final uri = via == 'call' ? Uri.parse(contact.telUrl) : wa.replace(queryParameters: {...wa.queryParameters, 'text': _greeting});
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && mounted) showMessage(context, 'Could not open ${via == 'call' ? 'the dialer' : 'WhatsApp'}. The number is ${contact.phone}');
  }

  Future<void> _interest() async {
    final sent = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _InterestSheet(widget.d),
    );
    if (sent == true && mounted) {
      setState(() => _interested = true);
      showMessage(context, '${_job.posterName} has your number now. Most posters call within a day.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.qj;
    final enums = ref.watch(enumsProvider);
    final hasNumber = widget.d.poster.phoneMasked != null;
    Widget reach(String via, String icon) => Expanded(
      child: OutlinedButton.icon(
        onPressed: _busy != null ? null : () => _reach(via),
        icon: _busy == via ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2)) : QjIcon(icon, size: 18),
        label: Text(enums.label(Enums.localJobContactVia, via)),
      ),
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.surface,
        border: Border(top: BorderSide(color: c.line)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (hasNumber)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    _contact == null ? 'Number is hidden: ${widget.d.poster.phoneMasked}' : "Poster's number: ${_contact!.phone}",
                    style: context.text.bodySmall,
                  ),
                ),
              Row(
                children: [
                  ChatStartButton(
                    subjectType: 'local_job',
                    subjectId: _job.id,
                    from: localJobPath(_job.slug),
                    label: 'Chat with the poster',
                    vertical: 'local_jobs',
                    category: _job.categorySlug,
                    city: _job.citySlug,
                    compact: true,
                  ),
                  const SizedBox(width: 8),
                  if (hasNumber) ...[reach('call', QjIcons.call), const SizedBox(width: 8), reach('whatsapp', QjIcons.wa), const SizedBox(width: 8)],
                  Expanded(
                    flex: hasNumber ? 1 : 2,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(minimumSize: const Size(0, 48)),
                      onPressed: _interested ? null : _interest,
                      icon: QjIcon(_interested ? QjIcons.checkCircle : QjIcons.zap, size: 18, color: Colors.white),
                      label: Text(_interested ? 'Sent' : 'Interested', maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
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

class _InterestSheet extends ConsumerStatefulWidget {
  const _InterestSheet(this.d);
  final LocalJobDetail d;

  @override
  ConsumerState<_InterestSheet> createState() => _InterestSheetState();
}

class _InterestSheetState extends ConsumerState<_InterestSheet> {
  final _message = TextEditingController();
  var _busy = false;
  String? _error;

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(localJobsRepositoryProvider).interest(widget.d.card.id, message: _message.text);
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (!mounted) return;
      if (e.code == ApiErrorCode.unauthenticated) {
        Navigator.pop(context);
        return _toLogin(context, widget.d.card.slug);
      }
      setState(() => _error = e.fieldError('message') ?? _tapError(e, contact: false));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(header: true, child: Text('I am interested', style: context.text.titleLarge)),
        const SizedBox(height: 6),
        Text('${widget.d.card.posterName} gets your name and mobile number and can call you.', style: context.text.bodyMedium),
        const SizedBox(height: 16),
        FormErrorBanner(_error),
        TextField(
          controller: _message,
          maxLength: 300,
          minLines: 2,
          maxLines: 4,
          decoration: const InputDecoration(
            labelText: 'A line for the poster (optional)',
            hintText: 'E.g. I have 2 years of experience and live nearby. I can start tomorrow.',
          ),
        ),
        const SizedBox(height: 8),
        Text('Never pay a fee or deposit to get a job.', style: context.text.bodySmall),
        const SizedBox(height: 16),
        BusyButton(label: 'Send', busyLabel: 'Sending', busy: _busy, onPressed: _send),
      ],
    ),
  );
}

class _ReportSheet extends ConsumerStatefulWidget {
  const _ReportSheet(this.d);
  final LocalJobDetail d;

  @override
  ConsumerState<_ReportSheet> createState() => _ReportSheetState();
}

class _ReportSheetState extends ConsumerState<_ReportSheet> {
  final _note = TextEditingController();
  String? _reason;
  var _busy = false;
  String? _error, _noteError;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    // the same rules as localJobReportSchema, so the person hears about them before sending
    if (_reason == null) return setState(() => _error = 'Pick a reason.');
    if (_reason == 'other' && _note.text.trim().isEmpty) return setState(() => _noteError = 'Tell us what is wrong.');
    setState(() {
      _busy = true;
      _error = _noteError = null;
    });
    try {
      await ref.read(localJobsRepositoryProvider).report(widget.d.card.id, reason: _reason!, note: _note.text);
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (!mounted) return;
      if (e.code == ApiErrorCode.unauthenticated) {
        Navigator.pop(context);
        return _toLogin(context, widget.d.card.slug);
      }
      setState(() {
        _noteError = e.fieldError('note');
        _error = _noteError == null ? e.formMessage : null;
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final enums = ref.watch(enumsProvider);
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(header: true, child: Text('Report this job', style: context.text.titleLarge)),
            const SizedBox(height: 6),
            Text('The poster is not told who reported.', style: context.text.bodyMedium),
            const SizedBox(height: 12),
            FormErrorBanner(_error),
            RadioGroup<String>(
              groupValue: _reason,
              onChanged: (v) => setState(() {
                _reason = v;
                _error = null;
              }),
              child: Column(
                children: [
                  for (final r in widget.d.reportReasons)
                    RadioListTile<String>(value: r, contentPadding: EdgeInsets.zero, title: Text(enums.label(Enums.localJobReportReason, r))),
                ],
              ),
            ),
            TextField(
              controller: _note,
              maxLength: 500,
              minLines: 2,
              maxLines: 4,
              decoration: InputDecoration(labelText: _reason == 'other' ? 'What is wrong?' : 'Anything else (optional)', errorText: _noteError),
            ),
            const SizedBox(height: 12),
            BusyButton(label: 'Send report', busyLabel: 'Sending', busy: _busy, onPressed: _send),
          ],
        ),
      ),
    );
  }
}
