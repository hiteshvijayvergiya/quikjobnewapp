import '../../core/config/shared_consts.g.dart';

import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../media/media_repository.dart';
import 'chat_format.dart';
import 'chat_models.dart';
import 'chats_repository.dart';

/// A friendly line for a failed chat action (chatErrorMessage on the web): the API's own words where they say
/// what to do (limits, blocks, a paused account, offer bounds), a pointer to the next step for the bare codes.
String chatError(Object e) {
  if (e is! ApiException) return errorText(e);
  final field = e.fieldErrors.values.where((l) => l.isNotEmpty).firstOrNull?.first;
  if (field != null) return field;
  return switch (e.code) {
    ApiErrorCode.unauthenticated => appL10n.chatSignInEnded,
    ApiErrorCode.notFound => appL10n.chatNoLongerAvailable,
    _ => e.formMessage,
  };
}

/// The separator between days.
class DayLabel extends StatelessWidget {
  const DayLabel(this.time, {super.key});
  final DateTime time;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(color: context.qj.surface2, borderRadius: BorderRadius.circular(QjRadius.pill)),
        child: Semantics(header: true, child: Text(ChatFmt.day(time), style: context.text.labelMedium)),
      ),
    ),
  );
}

/// One row of the chat: a bubble (text, photo or file), an offer card or a QuikJob update line.
class MessageRow extends ConsumerWidget {
  const MessageRow({
    super.key,
    required this.m,
    required this.mine,
    required this.read,
    required this.otherFirst,
    required this.offerSteps,
    required this.onRetry,
    required this.onOffer,
  });

  final ChatMessage m;
  final bool mine, read;
  final String otherFirst;

  /// ChatOfferAction values I may use on this message's offer now.
  final List<String> offerSteps;
  final void Function(ChatMessage m) onRetry;
  final void Function(String step, ChatOffer offer) onOffer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final q = context.qj;
    if (m.kind == 'system') {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Center(
          child: Text('${ChatFmt.system(m, enums)} · ${ChatFmt.time(m.createdAt)}', style: context.text.bodySmall, textAlign: TextAlign.center),
        ),
      );
    }

    final maxWidth = MediaQuery.sizeOf(context).width * 0.78;
    final Widget body;
    if (m.kind == 'offer' && m.offer != null) {
      body = _OfferCard(m: m, mine: mine, otherFirst: otherFirst, steps: offerSteps, onOffer: onOffer);
    } else {
      final media = m.deleted ? null : m.media;
      body = Container(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
        decoration: BoxDecoration(
          color: mine ? q.cobalt50 : q.surface2,
          borderRadius: BorderRadius.circular(QjRadius.md),
          border: m.pending == Pending.failed ? Border.all(color: q.rose) : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (media != null && m.kind == 'image' && (m.localBytes != null || previewImageMimes.contains(media.mime)))
              ChatPhoto(media: media, local: m.localBytes)
            else if (media != null)
              ChatFileTile(media: media, enabled: m.pending == null),
            if (m.deleted)
              Text(
                context.l10n.chatMessageDeleted,
                style: context.text.bodyMedium?.copyWith(fontStyle: FontStyle.italic, color: q.ink3),
              )
            else if (m.text != null)
              Padding(
                padding: EdgeInsets.only(top: media == null ? 0 : 6),
                child: SelectableText(m.text!, style: context.text.bodyLarge),
              ),
            const SizedBox(height: 2),
            _Meta(m: m, mine: mine, read: read, onRetry: onRetry),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Column(
        crossAxisAlignment: mine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: body,
          ),
          if (!mine && m.riskFlags.isNotEmpty && !m.deleted)
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    QjIcon(QjIcons.shield, size: 14, color: q.rose),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        context.l10n.chatRiskWarning(
                          m.riskFlags.map((f) => enums.label(Enums.chatRiskFlag, f).toLowerCase()).join(context.l10n.chatAnd),
                        ),
                        style: context.text.bodySmall?.copyWith(color: q.rose),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.m, required this.mine, required this.read, required this.onRetry});
  final ChatMessage m;
  final bool mine, read;
  final void Function(ChatMessage m) onRetry;

  @override
  Widget build(BuildContext context) {
    final q = context.qj;
    if (m.pending == Pending.failed) {
      return TextButton.icon(
        style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(0, 32), foregroundColor: q.rose),
        onPressed: () => onRetry(m),
        icon: QjIcon(QjIcons.alert, size: 14, color: q.rose),
        label: Text(context.l10n.chatNotSent),
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (m.editedAt != null && !m.deleted) Text(context.l10n.chatEdited, style: context.text.bodySmall),
        Text(ChatFmt.time(m.createdAt), style: context.text.bodySmall),
        if (mine) ...[
          const SizedBox(width: 4),
          if (m.pending == Pending.sending)
            Semantics(
              label: context.l10n.chatSending,
              child: const SizedBox.square(dimension: 12, child: CircularProgressIndicator(strokeWidth: 1.5)),
            )
          else
            QjIcon(
              read ? QjIcons.check2 : QjIcons.check,
              size: 14,
              color: read ? q.cobalt : q.ink3,
              semanticLabel: read ? context.l10n.chatRead : context.l10n.chatSent,
            ),
        ],
      ],
    );
  }
}

class _OfferCard extends ConsumerWidget {
  const _OfferCard({required this.m, required this.mine, required this.otherFirst, required this.steps, required this.onOffer});
  final ChatMessage m;
  final bool mine;
  final String otherFirst;
  final List<String> steps;
  final void Function(String step, ChatOffer offer) onOffer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final q = context.qj;
    final o = m.offer!;
    final status = enums.label(Enums.chatOfferStatus, o.status);
    return Semantics(
      container: true,
      label: mine
          ? context.l10n.chatYourOfferSem(ChatFmt.offerAmount(o), status)
          : context.l10n.chatOfferFromSem(otherFirst, ChatFmt.offerAmount(o), status),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: q.surface,
          borderRadius: BorderRadius.circular(QjRadius.md),
          border: Border.all(color: o.status == 'accepted' ? q.mint : q.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExcludeSemantics(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  QjIcon(QjIcons.tag, size: 14, color: q.cobalt),
                  const SizedBox(width: 6),
                  Text(switch ((o.parentId != null, mine)) {
                    (true, true) => context.l10n.chatCounterFromYou,
                    (true, false) => context.l10n.chatCounterFrom(otherFirst),
                    (false, true) => context.l10n.chatOfferFromYou,
                    (false, false) => context.l10n.chatOfferFrom(otherFirst),
                  }, style: context.text.labelMedium),
                ],
              ),
            ),
            const SizedBox(height: 4),
            ExcludeSemantics(
              child: Text(ChatFmt.offerAmount(o), style: context.text.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
            ),
            const SizedBox(height: 6),
            ExcludeSemantics(
              child: Tag(
                status,
                tone: o.status == 'accepted'
                    ? TagTone.good
                    : o.status == 'open'
                    ? TagTone.brand
                    : TagTone.neutral,
              ),
            ),
            if (o.status == 'open' && o.expiresAt != null) ...[
              const SizedBox(height: 4),
              Text(context.l10n.chatOpenUntil(ChatFmt.time(o.expiresAt!), ChatFmt.day(o.expiresAt!)), style: context.text.bodySmall),
            ],
            if (steps.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final s in steps)
                    s == 'accept'
                        ? FilledButton(onPressed: () => onOffer(s, o), child: Text(enums.label(Enums.chatOfferAction, s)))
                        : OutlinedButton(onPressed: () => onOffer(s, o), child: Text(enums.label(Enums.chatOfferAction, s))),
                ],
              ),
            ],
            const SizedBox(height: 4),
            Text(ChatFmt.time(m.createdAt), style: context.text.bodySmall),
          ],
        ),
      ),
    );
  }
}

/// A chat photo: png, jpeg, webp or gif only, loaded through the API's private download path.
class ChatPhoto extends ConsumerWidget {
  const ChatPhoto({super.key, required this.media, this.local});
  final ChatMedia media;
  final Uint8List? local;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ratio = media.width != null && media.height != null && media.height! > 0 ? media.width! / media.height! : 4 / 3;
    final bytes = local ?? ref.watch(chatFileProvider(media.downloadPath)).value;
    final failed = local == null && ref.watch(chatFileProvider(media.downloadPath)).hasError;
    final q = context.qj;
    return Semantics(
      button: bytes != null,
      label: context.l10n.chatPhotoSem(media.fileName),
      child: GestureDetector(
        onTap: bytes == null ? null : () => _view(context, bytes),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(QjRadius.sm),
          child: AspectRatio(
            aspectRatio: ratio.clamp(0.5, 2.0),
            child: bytes != null
                ? Image.memory(bytes, fit: BoxFit.cover, gaplessPlayback: true, errorBuilder: (_, _, _) => const _Broken())
                : Container(
                    color: q.surface3,
                    alignment: Alignment.center,
                    child: failed ? const _Broken() : const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2)),
                  ),
          ),
        ),
      ),
    );
  }

  void _view(BuildContext context, Uint8List bytes) => unawaited(
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog.fullscreen(
        backgroundColor: Colors.black,
        child: Stack(
          children: [
            Positioned.fill(child: InteractiveViewer(child: Image.memory(bytes))),
            PositionedDirectional(
              top: 8,
              end: 8,
              child: SafeArea(
                child: Row(
                  children: [
                    IconButton(
                      tooltip: context.l10n.chatSavePhoto,
                      onPressed: () => saveChatFile(ctx, media, bytes),
                      icon: const QjIcon(QjIcons.download, size: 22, color: QjTokensLight.white),
                    ),
                    IconButton(
                      tooltip: context.l10n.commonClose,
                      onPressed: () => Navigator.pop(ctx),
                      icon: const QjIcon(QjIcons.x, size: 22, color: QjTokensLight.white),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _Broken extends StatelessWidget {
  const _Broken();

  @override
  Widget build(BuildContext context) => Center(
    child: QjIcon(QjIcons.img, size: 24, color: context.qj.ink3, semanticLabel: context.l10n.chatPhotoFailed),
  );
}

/// Lets the person save a chat file where they choose. Files are never opened inside the app.
Future<void> saveChatFile(BuildContext context, ChatMedia media, Uint8List bytes) async {
  final saved = await FilePicker.saveFile(fileName: media.fileName, bytes: bytes, mimeType: media.mime);
  if (saved != null && context.mounted) showMessage(context, context.l10n.chatSavedFile(media.fileName));
}

/// Any other file: its name and size; a tap downloads it through the API and offers to save it.
class ChatFileTile extends ConsumerStatefulWidget {
  const ChatFileTile({super.key, required this.media, this.enabled = true});
  final ChatMedia media;
  final bool enabled;

  @override
  ConsumerState<ChatFileTile> createState() => _ChatFileTileState();
}

class _ChatFileTileState extends ConsumerState<ChatFileTile> {
  var _busy = false;

  Future<void> _download() async {
    setState(() => _busy = true);
    try {
      final bytes = await ref.read(chatsRepositoryProvider).download(widget.media.downloadPath);
      if (mounted) await saveChatFile(context, widget.media, bytes);
    } on ApiException catch (e) {
      if (mounted) showMessage(context, chatError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.media;
    return Semantics(
      button: widget.enabled,
      label: context.l10n.chatDownloadSem(m.fileName, ChatFmt.size(m.size)),
      excludeSemantics: true,
      child: InkWell(
        onTap: widget.enabled && !_busy ? _download : null,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              QjIcon(QjIcons.file, size: 22, color: context.qj.cobalt),
              const SizedBox(width: 8),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(m.fileName, maxLines: 2, overflow: TextOverflow.ellipsis, style: context.text.titleSmall),
                    Text(ChatFmt.size(m.size), style: context.text.bodySmall),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _busy
                  ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))
                  : QjIcon(QjIcons.download, size: 18, color: context.qj.ink2),
            ],
          ),
        ),
      ),
    );
  }
}

/// Make an offer, or answer one with a counter: an amount within the bounds offerRules gives.
class OfferSheet extends StatefulWidget {
  const OfferSheet({super.key, required this.rules, required this.currency, required this.onSend, this.counterTo});
  final OfferRules rules;
  final String currency;
  final ChatOffer? counterTo;
  final Future<void> Function(int amount) onSend;

  @override
  State<OfferSheet> createState() => _OfferSheetState();
}

class _OfferSheetState extends State<OfferSheet> {
  final _amount = TextEditingController();
  var _busy = false;
  String? _error;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  String get _bounds {
    final r = widget.rules;
    if (r.min == null || r.max == null) return '';
    return context.l10n.chatOfferBounds(ChatFmt.offerAmount(_offer(r.min!)), ChatFmt.offerAmount(_offer(r.max!)));
  }

  ChatOffer _offer(num amount) =>
      ChatOffer(id: 0, conversationId: 0, byId: 0, amount: amount, currency: widget.currency, status: 'open', expiresAt: null);

  Future<void> _submit() async {
    final amount = int.tryParse(_amount.text.trim());
    final r = widget.rules;
    if (amount == null || amount <= 0) return setState(() => _error = context.l10n.chatEnterAmount);
    if ((r.min != null && amount < r.min!) || (r.max != null && amount > r.max!)) return setState(() => _error = _bounds);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.onSend(amount);
      if (mounted) Navigator.pop(context);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = chatError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final left = widget.rules.left;
    final counter = widget.counterTo;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(counter != null ? context.l10n.chatCounterTitle : context.l10n.chatMakeOfferTitle, style: context.text.titleLarge),
          ),
          const SizedBox(height: 6),
          Text(
            counter != null ? context.l10n.chatTheyOffered(ChatFmt.offerAmount(counter)) : context.l10n.chatOfferIntro,
            style: context.text.bodyMedium,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _amount,
            autofocus: true,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              labelText: context.l10n.chatYourOfferLabel(widget.currency),
              errorText: _error,
              helperText: '$_bounds ${context.l10n.chatOffersLeft(left)}'.trim(),
              helperMaxLines: 2,
            ),
            onSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: 16),
          BusyButton(
            label: counter != null ? context.l10n.chatSendCounter : context.l10n.chatSendOffer,
            busyLabel: context.l10n.chatSending,
            busy: _busy,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}

/// Report the chat: a ChatReportReason and a note ("other" needs one), as chatReportSchema.
class ReportChatSheet extends ConsumerStatefulWidget {
  const ReportChatSheet({super.key, required this.conversationId, required this.otherFirst});
  final int conversationId;
  final String otherFirst;

  @override
  ConsumerState<ReportChatSheet> createState() => _ReportChatSheetState();
}

class _ReportChatSheetState extends ConsumerState<ReportChatSheet> {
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
    if (_reason == null) return setState(() => _error = context.l10n.chatPickReason);
    if (_reason == 'other' && _note.text.trim().isEmpty) return setState(() => _noteError = context.l10n.chatTellWrong);
    setState(() {
      _busy = true;
      _error = _noteError = null;
    });
    try {
      await ref.read(chatsRepositoryProvider).report(widget.conversationId, reason: _reason!, note: _note.text);
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _noteError = e.fieldError('note');
        _error = _noteError == null ? chatError(e) : null;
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
            Semantics(header: true, child: Text(context.l10n.chatReportTitle, style: context.text.titleLarge)),
            const SizedBox(height: 6),
            Text(context.l10n.chatReportIntro(widget.otherFirst), style: context.text.bodyMedium),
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
                  for (final o in enums.options(Enums.chatReportReason))
                    RadioListTile<String>(value: o.value, contentPadding: EdgeInsets.zero, title: Text(o.label)),
                ],
              ),
            ),
            TextField(
              controller: _note,
              maxLength: FieldMax.chatReportNote,
              minLines: 2,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: _reason == 'other' ? context.l10n.chatWhatWrong : context.l10n.chatAnythingElse,
                errorText: _noteError,
              ),
            ),
            const SizedBox(height: 12),
            BusyButton(label: context.l10n.chatSendReport, busyLabel: context.l10n.chatSending, busy: _busy, onPressed: _send),
          ],
        ),
      ),
    );
  }
}
