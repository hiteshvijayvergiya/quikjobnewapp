import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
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
import '../auth/session.dart';
import '../local_jobs/local_job_form_parts.dart' show PlaceField;
import '../local_jobs/my_local_jobs_repository.dart' show Place, myLocalJobsRepositoryProvider;
import '../media/media_repository.dart';
import 'account_repository.dart';
import 'account_widgets.dart';
import '../../l10n/l10n.dart';

/// Profile checks that mirror profileUpdateSchema in shared/src/schemas/account.ts. Headline and about may be empty
/// (the API clears them); the about length comes from accounts.bio_max.
abstract final class ProfileRules {
  static const headlineMax = FieldMax.headline;

  static String? headline(String? v) => (v ?? '').trim().isEmpty ? null : Validators.text(v, appL10n.accLabelHeadline, max: headlineMax);

  static String? bio(String? v, int bioMax) => (v ?? '').trim().isEmpty ? null : Validators.text(v, appL10n.accLabelBio, max: bioMax);
}

/// /account/profile (the web's /account): photo, name, city, headline and about. Email and mobile are changed on
/// /account/contact, as they need a code.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => AccountPage(
    title: context.l10n.accountProfile,
    icon: 'profile',
    body: KeepData(
      value: ref.watch(profileProvider),
      onRetry: () => ref.invalidate(profileProvider),
      data: (p) => ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          _Header(profile: p),
          const SizedBox(height: 16),
          // keyed by account, so a reload after saving keeps what was typed and the "saved" note
          _ProfileForm(key: ValueKey(p.id), profile: p),
          _ContactLinks(profile: p),
        ],
      ),
    ),
  );
}

String _initials(String name) => name.split(' ').where((w) => w.isNotEmpty).take(2).map((w) => w.characters.first.toUpperCase()).join();

/// The photo with its camera button, the name and the verified badges (web .prof-cover).
class _Header extends ConsumerStatefulWidget {
  const _Header({required this.profile});
  final Profile profile;

  @override
  ConsumerState<_Header> createState() => _HeaderState();
}

class _HeaderState extends ConsumerState<_Header> {
  var _busy = false;
  String? _problem;

  /// Picking a photo uploads it (purpose avatar) and saves it at once, as on the web.
  Future<void> _pick() async {
    final l = context.l10n;
    final s = ref.read(settingsProvider);
    final exts = extensionsFor(s.imageTypes);
    final PlatformFile? file;
    try {
      file = await FilePicker.pickFile(type: FileType.custom, allowedExtensions: exts);
    } on Exception {
      return setState(() => _problem = l.accPhotosOpenFailed);
    }
    if (file == null) return;
    final ext = (file.extension ?? '').toLowerCase();
    final mime = mimeFor(file.name);
    final size = await file.length() ?? 0;
    // checked here first: the API refuses these anyway, after the upload
    String? problem;
    if (!exts.contains(ext) || mime == null) {
      problem = l.accPhotoType(s.imageTypes.join(', '));
    } else if (size > s.imageMaxMb * 1024 * 1024) {
      problem = l.accPhotoTooBig(s.imageMaxMb);
    } else if (size == 0) {
      problem = l.accFileEmpty;
    }
    if (problem != null) return setState(() => _problem = problem);
    setState(() {
      _busy = true;
      _problem = null;
    });
    try {
      final bytes = await file.readAsBytes();
      final id = await ref.read(mediaRepositoryProvider).upload(purpose: 'avatar', fileName: file.name, bytes: bytes, mime: mime!);
      await ref.read(accountRepositoryProvider).updateProfile({'avatarMediaId': id});
      ref.invalidate(profileProvider);
      await ref.read(sessionProvider.notifier).refresh();
      if (mounted) showMessage(context, context.l10n.accPhotoSaved);
    } on ApiException catch (e) {
      if (mounted) setState(() => _problem = e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.profile;
    final c = context.qj;
    final enums = ref.watch(enumsProvider);
    final url = p.avatarUrl == null ? null : ref.watch(configProvider).mediaUrl(p.avatarUrl!);
    final sub = [?p.headline, ?p.city?.name].join(' · ');
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              radius: 52,
              backgroundColor: c.cobalt100,
              foregroundImage: url == null ? null : NetworkImage(url),
              child: Text(_initials(p.name), style: context.text.headlineSmall?.copyWith(color: c.cobalt)),
            ),
            PositionedDirectional(
              end: -14,
              bottom: -6,
              child: IconButton.filled(
                tooltip: p.avatarUrl == null ? context.l10n.accAddPhoto : context.l10n.accChangePhoto,
                onPressed: _busy ? null : _pick,
                icon: _busy
                    ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))
                    : QjIcon(QjIcons.camera, size: 18, color: context.qj.onCobalt),
              ),
            ),
          ],
        ),
        if (_problem != null) ...[
          const SizedBox(height: 8),
          Semantics(
            liveRegion: true,
            child: Text(
              _problem!,
              style: context.text.bodySmall?.copyWith(color: c.roseInk),
              textAlign: TextAlign.center,
            ),
          ),
        ],
        const SizedBox(height: 12),
        Semantics(
          header: true,
          child: Text(p.name, style: context.text.headlineSmall, textAlign: TextAlign.center),
        ),
        if (sub.isNotEmpty || p.accountType != null)
          Text(sub.isNotEmpty ? sub : enums.label(Enums.accountType, p.accountType), style: context.text.bodyMedium, textAlign: TextAlign.center),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            if (p.phone == null || p.phoneVerified || ref.watch(settingsProvider).smsCodes)
              Tag(
                p.phone == null ? context.l10n.accNoMobile : (p.phoneVerified ? context.l10n.accMobileVerified : context.l10n.accMobileNotVerified),
                icon: p.phoneVerified ? QjIcons.checkCircle : QjIcons.phone,
                tone: p.phoneVerified ? TagTone.good : TagTone.warn,
              ),
            if (p.email != null)
              Tag(
                p.emailVerified ? context.l10n.accEmailVerified : context.l10n.accEmailNotVerified,
                icon: QjIcons.mail,
                tone: p.emailVerified ? TagTone.good : TagTone.warn,
              ),
          ],
        ),
      ],
    );
  }
}

/// Name, city, headline and about (web ProfileForm).
class _ProfileForm extends ConsumerStatefulWidget {
  const _ProfileForm({super.key, required this.profile});
  final Profile profile;

  @override
  ConsumerState<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends ConsumerState<_ProfileForm> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.profile.name);
  late final _headline = TextEditingController(text: widget.profile.headline ?? '');
  late final _bio = TextEditingController(text: widget.profile.bio ?? '');
  late Place? _city = widget.profile.city;
  var _dirty = false;
  var _saved = false;
  var _busy = false;
  ApiException? _error;

  @override
  void dispose() {
    _name.dispose();
    _headline.dispose();
    _bio.dispose();
    super.dispose();
  }

  void _touch() {
    if (_dirty && !_saved) return;
    setState(() {
      _dirty = true;
      _saved = false;
    });
  }

  Future<void> _save() async {
    setState(() => _error = null);
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      await ref.read(accountRepositoryProvider).updateProfile({
        'name': Validators.collapse(_name.text),
        // "" clears an optional field, as the web's form sends it
        'headline': Validators.collapse(_headline.text),
        'bio': _bio.text.trim(),
        'cityId': _city?.id,
      });
      // the header shows the saved profile; the Account tab shows the name from the session
      ref.invalidate(profileProvider);
      await ref.read(sessionProvider.notifier).reload();
      if (!mounted) return;
      setState(() {
        _dirty = false;
        _saved = true;
      });
      showMessage(context, context.l10n.accProfileUpdated);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bioMax = ref.watch(settingsProvider).bioMax;
    final v = ref.watch(validatorsProvider);
    final fieldKeys = {'name', 'headline', 'bio', 'cityId'};
    final top = _error == null || _error!.fieldErrors.keys.any(fieldKeys.contains) ? null : _error!.formMessage;
    return SettingsSection(
      title: context.l10n.accPersonalDetails,
      icon: QjIcons.user,
      children: [
        Form(
          key: _form,
          onChanged: _touch,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FormErrorBanner(top),
              TextFormField(
                controller: _name,
                textCapitalization: TextCapitalization.words,
                autofillHints: const [AutofillHints.name],
                inputFormatters: [LengthLimitingTextInputFormatter(FieldMax.personName)],
                validator: v.name,
                decoration: InputDecoration(labelText: context.l10n.accFullName, errorText: _error?.fieldError('name')),
              ),
              const SizedBox(height: 16),
              PlaceField(
                label: context.l10n.accCity,
                placeholder: context.l10n.accTypeYourCity,
                value: _city,
                error: _error?.fieldError('cityId'),
                search: (q) => ref.read(myLocalJobsRepositoryProvider).cities(q),
                onPick: (p) {
                  setState(() => _city = p);
                  _touch();
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _headline,
                inputFormatters: [LengthLimitingTextInputFormatter(ProfileRules.headlineMax)],
                validator: ProfileRules.headline,
                decoration: InputDecoration(
                  labelText: context.l10n.accHeadline,
                  hintText: context.l10n.accHeadlineHint,
                  helperText: context.l10n.accHeadlineHelp,
                  helperMaxLines: 2,
                  errorText: _error?.fieldError('headline'),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _bio,
                minLines: 3,
                maxLines: 6,
                maxLength: bioMax,
                // let the counter show past the limit too, so the validator's message explains it
                maxLengthEnforcement: MaxLengthEnforcement.none,
                validator: (s) => ProfileRules.bio(s, bioMax),
                decoration: InputDecoration(
                  labelText: context.l10n.accAbout,
                  hintText: context.l10n.accAboutHint,
                  alignLabelWithHint: true,
                  errorText: _error?.fieldError('bio'),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Semantics(
                      liveRegion: true,
                      child: Text(
                        _dirty ? context.l10n.accUnsavedChanges : (_saved ? context.l10n.accAllChangesSaved : ''),
                        style: context.text.bodySmall?.copyWith(color: _dirty ? context.qj.ink : context.qj.ink3),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 170,
                    child: BusyButton(label: context.l10n.accSaveChanges, busyLabel: context.l10n.accSaving, busy: _busy, onPressed: _save),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ContactLinks extends ConsumerWidget {
  const _ContactLinks({required this.profile});
  final Profile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cc = ref.watch(settingsProvider).phoneCountryCode;
    Widget row(String label, String value, String action, String path) => ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label, style: context.text.titleSmall),
      subtitle: Text(value),
      trailing: OutlinedButton(onPressed: () => context.push(path), child: Text(action)),
    );
    return SettingsSection(
      title: context.l10n.accountContact,
      icon: QjIcons.phone,
      children: [
        row(
          context.l10n.accMobileNumber,
          profile.phone == null ? context.l10n.accAddMobileHint : showPhone(profile.phone!, cc),
          profile.phone == null ? context.l10n.accAddNumber : context.l10n.accChange,
          '/account/contact',
        ),
        row(
          context.l10n.accEmail,
          profile.email ?? context.l10n.accAddEmailHint,
          profile.email == null ? context.l10n.accAddEmail : context.l10n.accChange,
          '/account/contact',
        ),
      ],
    );
  }
}
