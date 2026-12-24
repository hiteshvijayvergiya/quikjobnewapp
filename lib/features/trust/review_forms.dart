import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import 'trust_repository.dart';
import 'trust_widgets.dart';

/// Lengths fixed in shared/src/schemas/verify.ts (REVIEW_TITLE_MAX, REVIEW_REPLY_MAX, reasonNote).
const _titleMax = 100, _replyMax = 1000, _noteMax = 500;

/// "Write at least n characters", as longText in shared.
String? tooShort(String text, int min) => text.trim().length < min ? appL10n.valTooShort(min) : null;

/// Write or change the one review a person may have for a company or seller. Pops true once saved.
class ReviewForm extends ConsumerStatefulWidget {
  const ReviewForm(this.subject, {super.key, this.mine});
  final Subject subject;
  final Review? mine;

  @override
  ConsumerState<ReviewForm> createState() => _ReviewFormState();
}

class _ReviewFormState extends ConsumerState<ReviewForm> {
  late final _title = TextEditingController(text: widget.mine?.title);
  late final _text = TextEditingController(text: widget.mine?.text);
  late var _stars = widget.mine?.stars ?? 0;
  late String? _relation = widget.mine?.relation;
  var _errors = <String, String?>{};
  String? _error;
  var _busy = false;

  bool get _company => widget.subject.kind == 'company';

  @override
  void dispose() {
    _title.dispose();
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final l = context.l10n;
    // the same rules as reviewSchema in shared
    final errors = {
      'stars': _stars == 0 ? l.valStars : null,
      'relation': _company && _relation == null ? l.valRelation : null,
      'title': _company ? tooShort(_title.text, 3) : null,
      'text': tooShort(_text.text, ref.read(settingsProvider).reviewTextMin),
    };
    setState(() {
      _errors = errors;
      _error = null;
    });
    if (errors.values.any((e) => e != null)) return;
    setState(() => _busy = true);
    try {
      final saved = await ref
          .read(trustRepositoryProvider)
          .save(widget.subject, stars: _stars, title: _company ? _title.text.trim() : null, text: _text.text.trim(), relation: _relation);
      if (!mounted) return;
      showMessage(context, saved.status == 'approved' ? l.reviewSentLive : l.reviewSentCheck);
      Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _errors = {for (final k in e.fieldErrors.keys) k: e.fieldError(k)};
        _error = _errors.keys.any(errors.containsKey) ? null : e.formMessage;
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = ref.watch(settingsProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FormErrorBanner(_error),
        StarPick(label: l.reviewStars, value: _stars, error: _errors['stars'], onChanged: (n) => setState(() => _stars = n)),
        const SizedBox(height: 12),
        if (_company) ...[
          EnumRadios(
            label: l.reviewRelation,
            enumName: Enums.reviewRelation,
            value: _relation,
            error: _errors['relation'],
            onChanged: (v) => setState(() => _relation = v),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _title,
            maxLength: _titleMax,
            decoration: InputDecoration(labelText: l.reviewHeading, errorText: _errors['title']),
          ),
          const SizedBox(height: 8),
        ],
        TextField(
          controller: _text,
          minLines: 4,
          maxLines: 10,
          maxLength: s.reviewTextMax,
          decoration: InputDecoration(
            labelText: l.reviewText,
            helperText: _company ? l.reviewHintCompany : l.reviewHintSeller,
            helperMaxLines: 4,
            errorText: _errors['text'],
            errorMaxLines: 3,
          ),
        ),
        const SizedBox(height: 8),
        Text('${_company ? l.reviewNoName : l.reviewShortName} ${l.reviewEditDays(s.reviewEditDays)}', style: context.text.bodySmall),
        const SizedBox(height: 12),
        BusyButton(label: l.reviewSend, busy: _busy, onPressed: _send),
      ],
    );
  }
}

/// Report a review to the team. Pops true once sent.
class ReviewReportForm extends ConsumerStatefulWidget {
  const ReviewReportForm(this.id, {super.key});
  final int id;

  @override
  ConsumerState<ReviewReportForm> createState() => _ReviewReportFormState();
}

class _ReviewReportFormState extends ConsumerState<ReviewReportForm> {
  final _note = TextEditingController();
  String? _reason, _reasonError, _noteError, _error;
  var _busy = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final l = context.l10n;
    setState(() {
      _reasonError = _reason == null ? l.valReviewReason : null;
      _noteError = _reason == 'other' && _note.text.trim().isEmpty ? l.valReviewWrong : null;
      _error = null;
    });
    if (_reasonError != null || _noteError != null) return;
    setState(() => _busy = true);
    try {
      await ref.read(trustRepositoryProvider).report(widget.id, _reason!, _note.text);
      if (!mounted) return;
      showMessage(context, l.reviewReported);
      Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FormErrorBanner(_error),
        EnumRadios(enumName: Enums.reviewReportReason, value: _reason, error: _reasonError, onChanged: (v) => setState(() => _reason = v)),
        TextField(
          controller: _note,
          minLines: 2,
          maxLines: 4,
          maxLength: _noteMax,
          decoration: InputDecoration(labelText: l.reviewNote, errorText: _noteError),
        ),
        const SizedBox(height: 12),
        BusyButton(label: l.reviewReport, busy: _busy, onPressed: _send),
      ],
    );
  }
}

/// The company's or seller's one answer to a review. Pops true once sent.
class ReviewAnswerForm extends ConsumerStatefulWidget {
  const ReviewAnswerForm(this.review, {super.key});
  final Review review;

  @override
  ConsumerState<ReviewAnswerForm> createState() => _ReviewAnswerFormState();
}

class _ReviewAnswerFormState extends ConsumerState<ReviewAnswerForm> {
  late final _text = TextEditingController(text: widget.review.reply);
  String? _textError, _error;
  var _busy = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() {
      _textError = tooShort(_text.text, 3);
      _error = null;
    });
    if (_textError != null) return;
    setState(() => _busy = true);
    try {
      await ref.read(trustRepositoryProvider).reply(widget.review.id, _text.text.trim());
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _textError = e.fieldError('text');
        _error = _textError == null ? e.formMessage : null;
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FormErrorBanner(_error),
        TextField(
          controller: _text,
          minLines: 3,
          maxLines: 8,
          maxLength: _replyMax,
          decoration: InputDecoration(
            labelText: l.reviewYourAnswer,
            helperText: l.reviewAnswerHint,
            helperMaxLines: 3,
            errorText: _textError,
            errorMaxLines: 3,
          ),
        ),
        const SizedBox(height: 12),
        BusyButton(label: l.reviewAnswer, busy: _busy, onPressed: _send),
      ],
    );
  }
}
