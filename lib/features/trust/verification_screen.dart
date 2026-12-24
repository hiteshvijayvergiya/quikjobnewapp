import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/config/public_settings.dart';
import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../account/account_widgets.dart';
import '../media/media_repository.dart';
import '../tools/site_page.dart';
import 'trust_repository.dart';
import 'trust_widgets.dart';

/// The number of a document as the API reads it: capitals, no spaces.
String documentNumber(String raw) => raw.replaceAll(RegExp(r'\s'), '').toUpperCase();

/// The rules of verificationSchema in shared: no Aadhaar number (12 digits, or its 16-digit virtual id), and the GST or
/// RERA format from settings.
String? documentNumberError(String kind, String raw, PublicSettings s) {
  final n = documentNumber(raw);
  if (RegExp(r'^(\d{12}|\d{16})$').hasMatch(n.replaceAll('-', ''))) return appL10n.valAadhaar;
  final pattern = switch (kind) {
    'gst' => s.gstPattern,
    'rera' => s.reraPattern,
    _ => r'^[A-Z0-9][A-Z0-9/-]{3,39}$',
  };
  return RegExp(pattern).hasMatch(n) ? null : appL10n.valDocNumber;
}

/// /account/verification (web VerificationPanel): what this account can prove, where each request stands, and sending
/// documents.
class VerificationScreen extends ConsumerWidget {
  const VerificationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    return AccountPage(
      title: l.accountVerification,
      icon: 'verification',
      body: KeepData(
        value: ref.watch(verificationsProvider),
        onRetry: () => ref.invalidate(verificationsProvider),
        data: (data) => ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            PageIntro(l.verifyIntro),
            if (data.needsCompany) ...[
              Callout(title: l.verifyCompanyFirst, tone: CalloutTone.warn),
              // the company is made on the website: the app has no employer pages
              FilledButton(onPressed: () => openSitePage(context, ref, ['employer', 'company']), child: Text(l.verifyCreateCompany)),
              const SizedBox(height: 16),
            ] else if (data.kinds.isEmpty)
              EmptyState(icon: QjIcons.shield, title: l.verifyNoneTitle, message: l.verifyNoneText),
            for (final k in data.kinds) _Kind(kind: k.kind, latest: k.latest, canSend: k.canSend, company: data.company),
          ],
        ),
      ),
    );
  }
}

class _Kind extends ConsumerWidget {
  const _Kind({required this.kind, required this.latest, required this.canSend, required this.company});
  final String kind;
  final Verification? latest;
  final bool canSend;
  final String? company;

  Future<void> _send(BuildContext context, WidgetRef ref, String title) async {
    if (await showFormSheet(context, title, _SendForm(kind))) {
      ref.invalidate(verificationsProvider);
      if (context.mounted) showMessage(context, context.l10n.verifySent);
    }
  }

  Future<void> _withdraw(BuildContext context, WidgetRef ref, int id) async {
    final l = context.l10n;
    if (!await confirmAction(context, title: l.verifyWithdrawQ, text: l.verifyWithdrawText, ok: l.verifyWithdraw, danger: true)) return;
    try {
      await ref.read(trustRepositoryProvider).withdraw(id);
    } on ApiException catch (e) {
      if (context.mounted) showMessage(context, e.formMessage);
    }
    ref.invalidate(verificationsProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final enums = ref.watch(enumsProvider);
    final v = latest;
    final title = enums.label(Enums.verificationKind, kind);
    return SettingsSection(
      title: title,
      icon: kind == 'identity' ? QjIcons.user : QjIcons.building,
      children: [
        Text(kind == 'identity' || company == null ? l.verifyIdentityHint : l.verifyCompanyHint(company!), style: context.text.bodyMedium),
        if (v != null) ...[
          const SizedBox(height: 10),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Tag(
              enums.label(Enums.verificationStatus, v.status),
              tone: switch (v.status) {
                'approved' => TagTone.good,
                'withdrawn' => TagTone.neutral,
                _ => TagTone.warn,
              },
            ),
          ),
          const SizedBox(height: 6),
          Text(
            [
              if (v.documentType != null) enums.label(Enums.identityDocument, v.documentType),
              if (v.numberEnd.isNotEmpty) l.verifyNumberEnd(v.numberEnd),
              if (v.at != null) Fmt.date(v.at!),
            ].join(' · '),
            style: context.text.bodySmall,
          ),
          if (v.reason != null && (v.status == 'rejected' || v.status == 'revoked')) ...[
            const SizedBox(height: 4),
            Text(
              [enums.label(Enums.verificationReason, v.reason), ?v.note].join('. '),
              style: context.text.bodyMedium?.copyWith(color: context.qj.roseInk),
            ),
          ],
        ],
        const SizedBox(height: 12),
        if (canSend) FilledButton(onPressed: () => _send(context, ref, title), child: Text(v == null ? l.verifySend : l.verifyAgain)),
        if (v?.status == 'pending') OutlinedButton(onPressed: () => _withdraw(context, ref, v!.id), child: Text(l.verifyWithdraw)),
      ],
    );
  }
}

class _SendForm extends ConsumerStatefulWidget {
  const _SendForm(this.kind);
  final String kind;

  @override
  ConsumerState<_SendForm> createState() => _SendFormState();
}

class _SendFormState extends ConsumerState<_SendForm> {
  final _number = TextEditingController();
  final _files = <({String id, String name})>[];
  String? _type, _uploading, _error;
  var _errors = <String, String?>{};
  var _consent = false, _busy = false;

  bool get _identity => widget.kind == 'identity';

  @override
  void dispose() {
    _number.dispose();
    super.dispose();
  }

  /// Each picked file goes up at once, so sending the request is quick.
  Future<void> _pick() async {
    final l = context.l10n;
    final s = ref.read(settingsProvider);
    final exts = extensionsFor(s.documentTypes);
    void fail(String m) => setState(() => _errors = {..._errors, 'mediaIds': m});
    final List<PickedFile> picked;
    try {
      picked = await ref.read(pickFilesProvider)(exts);
    } on Exception {
      return fail(l.chatFilesOpenFailed);
    }
    for (final f in picked.take(s.verifyFilesMax - _files.length)) {
      if (!mounted) return;
      final mime = mimeFor(f.name);
      // checked here first: the API refuses these anyway, after the upload
      if (mime == null || !exts.contains(f.name.split('.').last.toLowerCase())) return fail(l.chatFileTypes(s.documentTypes.join(', ')));
      if ((f.size ?? 0) > s.documentMaxMb * 1024 * 1024) return fail(l.chatFileTooBig(s.documentMaxMb));
      if (f.size == 0) return fail(l.chatFileEmpty);
      setState(() => _uploading = f.name);
      try {
        final id = await ref
            .read(mediaRepositoryProvider)
            .upload(purpose: 'verification_document', fileName: f.name, bytes: await f.read(), mime: mime);
        if (!mounted) return;
        setState(() {
          _files.add((id: id, name: f.name));
          _errors = {..._errors, 'mediaIds': null};
        });
      } on ApiException catch (e) {
        if (mounted) fail(e.formMessage);
        return;
      } finally {
        if (mounted) setState(() => _uploading = null);
      }
    }
  }

  Future<void> _send() async {
    final l = context.l10n;
    final errors = {
      'documentType': _identity && _type == null ? l.valDocType : null,
      'number': documentNumberError(widget.kind, _number.text, ref.read(settingsProvider)),
      'mediaIds': _files.isEmpty ? l.valDocFiles : null,
      'consent': _consent ? null : l.valDocConsent,
    };
    setState(() {
      _errors = errors;
      _error = null;
    });
    if (errors.values.any((e) => e != null)) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(trustRepositoryProvider)
          .sendDocuments(widget.kind, documentType: _type, number: documentNumber(_number.text), mediaIds: [for (final f in _files) f.id]);
      if (mounted) Navigator.pop(context, true);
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
        if (_identity) ...[
          Callout(title: l.verifyNoAadhaar, tone: CalloutTone.warn),
          EnumRadios(
            label: l.verifyDocType,
            enumName: Enums.identityDocument,
            value: _type,
            error: _errors['documentType'],
            onChanged: (v) => setState(() => _type = v),
          ),
          const SizedBox(height: 12),
        ],
        TextField(
          controller: _number,
          autocorrect: false,
          enableSuggestions: false,
          textCapitalization: TextCapitalization.characters,
          maxLength: 40,
          decoration: InputDecoration(labelText: l.verifyNumber, errorText: _errors['number'], errorMaxLines: 3),
        ),
        const SizedBox(height: 8),
        Text(l.verifyFiles, style: context.text.titleSmall),
        for (final f in _files)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const QjIcon(QjIcons.doc, size: 20),
            title: Text(f.name, maxLines: 1, overflow: TextOverflow.ellipsis),
            trailing: IconButton(
              tooltip: l.verifyRemove(f.name),
              onPressed: () => setState(() => _files.remove(f)),
              icon: const QjIcon(QjIcons.x, size: 18),
            ),
          ),
        const SizedBox(height: 8),
        if (_uploading != null)
          Text('${l.verifyUploading}: $_uploading', style: context.text.bodyMedium)
        else if (_files.length < s.verifyFilesMax)
          OutlinedButton.icon(onPressed: _pick, icon: const QjIcon(QjIcons.plus, size: 16), label: Text(l.verifyAdd)),
        const SizedBox(height: 4),
        Text(l.verifyFileRules(s.documentTypes.join(', ').toUpperCase(), s.documentMaxMb), style: context.text.bodySmall),
        FieldError(_errors['mediaIds']),
        const SizedBox(height: 12),
        Text('${l.verifyPrivate} ${l.verifyKeepDays(s.verifyKeepDays)}', style: context.text.bodySmall),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          value: _consent,
          onChanged: (v) => setState(() => _consent = v ?? false),
          title: Text(l.verifyConsent(s.siteName), style: context.text.bodyMedium),
        ),
        FieldError(_errors['consent']),
        const SizedBox(height: 12),
        BusyButton(label: l.verifySubmit, busy: _busy, onPressed: _uploading == null ? _send : null),
      ],
    );
  }
}
