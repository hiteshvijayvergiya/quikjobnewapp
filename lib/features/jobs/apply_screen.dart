import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/config/shared_consts.g.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../core/validation/validators.dart';
import '../../l10n/l10n.dart';
import '../auth/session.dart';
import '../career/career_repository.dart';
import '../growth/growth_cards.dart';
import '../growth/growth_repository.dart';
import '../media/media_repository.dart';
import '../notifications/reminders.dart';
import 'job_detail_screen.dart' show NeverPayNote;
import 'jobs_repository.dart';

/// Apply to a job (web `/jobs/<slug>/apply`): screening answers, a cover note and a resume: the one saved on the
/// career profile, or a new upload.
class ApplyScreen extends ConsumerWidget {
  const ApplyScreen({super.key, required this.slug});
  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(sessionProvider).value;
    final enums = ref.watch(enumsProvider);
    return Scaffold(
      appBar: AppBar(
        title: IconTitle(context.l10n.jobsApplyTitle, icon: 'account/applications'),
        leading: IconButton(
          tooltip: context.l10n.commonBack,
          onPressed: () => context.canPop() ? context.pop() : context.go('/jobs/$slug'),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
      ),
      body: me != null && !me.isSeeker
          ? EmptyState(
              icon: QjIcons.lock,
              title: context.l10n.jobsOnlyRoleCanApply(enums.label(Enums.accountType, 'seeker').toLowerCase()),
              message: context.l10n.jobsSignedInAs(enums.label(Enums.accountType, me.accountType).toLowerCase()),
            )
          : AsyncBody<JobDetail>(
              value: ref.watch(jobDetailProvider(slug)),
              onRetry: () => ref.invalidate(jobDetailProvider(slug)),
              data: (d) => _ApplyForm(d),
            ),
    );
  }
}

class _ApplyForm extends ConsumerStatefulWidget {
  const _ApplyForm(this.job);
  final JobDetail job;

  @override
  ConsumerState<_ApplyForm> createState() => _ApplyFormState();
}

class _ApplyFormState extends ConsumerState<_ApplyForm> {
  final _form = GlobalKey<FormState>();
  final _cover = TextEditingController();
  final _answers = <int, String>{};
  late final _textAnswers = {for (final q in widget.job.questions.where((q) => q.type == 'text')) q.id: TextEditingController()};
  String? _resumeName;
  String? _resumeId;
  String? _resumeError;
  var _uploading = false;

  /// With a resume saved on the career profile: send that one, unless the person picks a new file.
  var _useSaved = true;
  var _busy = false;
  var _missingChoice = false;
  ApiException? _error;

  /// Sent, and the job is in another city: ads there instead of the form.
  LifeMove? _move;

  @override
  void initState() {
    super.initState();
    // opening the form is starting it; the API forgets it once the application is in
    unawaited(tellStarted(ref, Started.applyJob, jobId: widget.job.card.id));
  }

  @override
  void dispose() {
    _cover.dispose();
    for (final c in _textAnswers.values) {
      c.dispose();
    }
    super.dispose();
  }

  /// The saved resume, once the career profile has loaded; none for anyone who has not saved one.
  CareerResume? get _saved => ref.read(careerProvider).value?.resume;

  Future<void> _pickResume() async {
    final picked = await pickResumeFile(ref.read(settingsProvider), context.l10n);
    if (!mounted) return;
    final file = picked.file;
    if (file == null) return setState(() => _resumeError = picked.problem);

    setState(() {
      _uploading = true;
      _resumeError = null;
      _resumeName = file.name;
      _resumeId = null;
    });
    try {
      final bytes = await file.read();
      final id = await ref.read(mediaRepositoryProvider).upload(purpose: 'resume', fileName: file.name, bytes: bytes, mime: file.mime);
      if (mounted) setState(() => _resumeId = id);
    } on ApiException catch (e) {
      if (mounted) setState(() => _resumeError = e.formMessage);
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _submit() async {
    final missing = widget.job.questions.any((q) => q.required && q.type != 'text' && (_answers[q.id] ?? '').isEmpty);
    setState(() {
      _error = null;
      _missingChoice = missing;
    });
    if (!_form.currentState!.validate() || missing) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(jobsRepositoryProvider)
          .apply(
            widget.job.card.id,
            coverNote: _cover.text,
            answers: {..._answers, for (final e in _textAnswers.entries) e.key: e.value.text},
            resumeMediaId: _saved != null && _useSaved ? _saved!.id : _resumeId,
          );
      if (!mounted) return;
      ref.invalidate(jobStateProvider(widget.job.card.id));
      final move = await ref.read(growthRepositoryProvider).lifeMove(widget.job.card.id);
      if (!mounted) return;
      if (move != null) return setState(() => _move = move);
      showMessage(context, context.l10n.jobsApplicationSent);
      context.go('/jobs/${widget.job.card.slug}');
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_move case final move?) return LifeMoveView(move, onDone: () => context.go('/employee/applications'));
    final c = context.qj;
    final job = widget.job;
    final known = {'coverNote', 'resumeMediaId', for (final q in job.questions) 'answers.${q.id}'};
    final top = _error == null || _error!.fieldErrors.keys.any(known.contains) ? null : _error!.formMessage;
    // a profile that fails to load only hides the choice: the upload still works
    final saved = ref.watch(careerProvider).value?.resume;
    final useSaved = saved != null && _useSaved;

    return Form(
      key: _form,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          Text(job.card.title, style: context.text.headlineSmall),
          Text(job.card.companyName, style: context.text.bodyMedium),
          const SizedBox(height: 20),
          FormErrorBanner(top),
          for (final q in job.questions) ...[
            _QuestionField(
              q: q,
              controller: _textAnswers[q.id],
              value: _answers[q.id],
              onChanged: (v) => setState(() => _answers[q.id] = v),
              errorText:
                  _error?.fieldError('answers.${q.id}') ??
                  (_missingChoice && q.required && q.type != 'text' && (_answers[q.id] ?? '').isEmpty ? context.l10n.jobsAnswerThis : null),
            ),
            const SizedBox(height: 16),
          ],
          Text(context.l10n.jobsResume, style: context.text.titleSmall),
          const SizedBox(height: 8),
          if (saved != null)
            RadioGroup<bool>(
              groupValue: _useSaved,
              onChanged: (v) => setState(() => _useSaved = v ?? true),
              child: Column(
                children: [
                  RadioListTile<bool>(
                    value: true,
                    contentPadding: EdgeInsets.zero,
                    title: Text(context.l10n.cpUseSavedResume),
                    subtitle: Text(saved.fileName, maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                  RadioListTile<bool>(value: false, contentPadding: EdgeInsets.zero, title: Text(context.l10n.cpUploadNewResume)),
                ],
              ),
            ),
          if (!useSaved)
            OutlinedButton.icon(
              onPressed: _uploading || _busy ? null : _pickResume,
              icon: _uploading
                  ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))
                  : QjIcon(_resumeId != null ? QjIcons.checkCircle : QjIcons.upload, size: 18, color: _resumeId != null ? c.mint : null),
              label: Text(
                _uploading ? context.l10n.jobsUploadingFile(_resumeName ?? '') : (_resumeName ?? context.l10n.jobsUploadResume),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          if ((_resumeError ?? _error?.fieldError('resumeMediaId')) case final msg?)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(msg, style: context.text.bodySmall?.copyWith(color: c.roseInk)),
            ),
          const SizedBox(height: 20),
          TextFormField(
            controller: _cover,
            maxLines: 5,
            maxLength: FieldMax.coverNote,
            validator: (v) => (v ?? '').trim().isEmpty ? null : Validators.text(v, context.l10n.jobsCoverNoteName, max: FieldMax.coverNote),
            decoration: InputDecoration(
              labelText: context.l10n.jobsCoverNoteLabel,
              hintText: context.l10n.jobsCoverNoteHint,
              alignLabelWithHint: true,
              errorText: _error?.fieldError('coverNote'),
            ),
          ),
          const SizedBox(height: 8),
          const NeverPayNote(),
          const SizedBox(height: 16),
          BusyButton(
            label: context.l10n.jobsSendApplication,
            busyLabel: context.l10n.jobsSending,
            busy: _busy || _uploading,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}

class _QuestionField extends StatelessWidget {
  const _QuestionField({required this.q, required this.controller, required this.value, required this.onChanged, this.errorText});
  final JobQuestion q;
  final TextEditingController? controller;
  final String? value;
  final ValueChanged<String> onChanged;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final label = '${q.question}${q.required ? ' *' : ''}';
    if (q.type == 'text') {
      return TextFormField(
        controller: controller,
        maxLength: FieldMax.applyAnswer,
        validator: (v) =>
            !q.required && (v ?? '').trim().isEmpty ? null : Validators.text(v, context.l10n.jobsYourAnswerName, max: FieldMax.applyAnswer),
        decoration: InputDecoration(labelText: label, errorText: errorText),
      );
    }
    // yes_no sends "yes" / "no", as the API expects
    final choices = q.type == 'yes_no' ? [('yes', context.l10n.jobsYes), ('no', context.l10n.jobsNo)] : [for (final o in q.options) (o, o)];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: context.text.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [for (final (v, l) in choices) ChoiceChip(label: Text(l), selected: value == v, onSelected: (_) => onChanged(v))],
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(errorText!, style: context.text.bodySmall?.copyWith(color: context.qj.roseInk)),
          ),
      ],
    );
  }
}
