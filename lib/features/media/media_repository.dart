import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/config/public_settings.dart';
import '../../core/json.dart';
import '../../l10n/l10n.dart';

/// MIME types for the file kinds the API accepts (MEDIA_TYPES in shared), by extension.
const _mimeByExt = {
  'pdf': 'application/pdf',
  'doc': 'application/msword',
  'docx': 'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
  'jpeg': 'image/jpeg',
  'jpg': 'image/jpeg',
  'png': 'image/png',
  'webp': 'image/webp',
  'gif': 'image/gif',
};

/// MEDIA_TYPES keys (as settings name them, e.g. media.chat_types) to the file extensions a picker accepts.
List<String> extensionsFor(List<String> types) => [
  for (final t in types) ...(t == 'jpeg' ? const ['jpg', 'jpeg'] : [t]),
];

/// The only kinds a chat may show inline; every other file is offered as a download.
const previewImageMimes = {'image/png', 'image/jpeg', 'image/webp', 'image/gif'};

String? mimeFor(String fileName) {
  final dot = fileName.lastIndexOf('.');
  return dot < 0 ? null : _mimeByExt[fileName.substring(dot + 1).toLowerCase()];
}

/// Uploads through /v1/media in three steps, like the web (web/src/lib/upload.ts):
/// announce the file, PUT the bytes where the API says, then confirm. Returns the media id.
/// [MediaRepository.upload]'s onProgress hears 1/3, 2/3 and 1 as the steps finish, for a per-file progress bar.
class MediaRepository {
  MediaRepository(this._api);
  final ApiClient _api;

  Future<String> upload({
    required String purpose,
    required String fileName,
    required Uint8List bytes,
    required String mime,
    void Function(double done)? onProgress,
  }) async {
    final created = (await _api.post('/v1/media', {'purpose': purpose, 'fileName': fileName, 'size': bytes.length, 'mime': mime})).map;
    final id = created.obj('media')!.str('id');
    final upload = created.obj('upload')!;
    onProgress?.call(1 / 3);
    await _api.putBytes(
      upload.str('url'),
      bytes,
      headers: {for (final h in (upload.obj('headers') ?? const {}).entries) h.key: '${h.value}'},
      withAuth: upload.flag('withAuth'),
    );
    onProgress?.call(2 / 3);
    await _api.post('/v1/media/$id/complete');
    onProgress?.call(1);
    return id;
  }
}

final mediaRepositoryProvider = Provider<MediaRepository>((ref) => MediaRepository(ref.watch(apiProvider)));

/// A file the person picked: its name, size in bytes (null when the platform cannot tell) and its bytes.
typedef PickedFile = ({String name, int? size, Future<Uint8List> Function() read});

/// Opens the system picker for several files of the given extensions; empty when cancelled. A provider, so tests
/// can hand in files without a platform picker.
final pickFilesProvider = Provider<Future<List<PickedFile>> Function(List<String> extensions)>(
  (ref) =>
      (extensions) async => [
        for (final f in await FilePicker.pickFiles(type: FileType.custom, allowedExtensions: extensions))
          (name: f.name, size: await f.length(), read: f.readAsBytes),
      ],
);

/// Takes one photo with the camera (image_picker; file_picker has no camera); null when cancelled. A provider, so tests
/// need no camera.
final takePhotoProvider = Provider<Future<PickedFile?> Function()>(
  (ref) => () async {
    // a phone photo is often 5+ MB: a smaller copy still shows well on an ad and stays under media.image_max_mb
    final x = await ImagePicker().pickImage(source: ImageSource.camera, maxWidth: 2560, imageQuality: 85);
    return x == null ? null : (name: x.name, size: await x.length(), read: x.readAsBytes);
  },
);

/// A resume the person picked and that passed the checks below.
typedef ResumeFile = ({String name, String mime, Future<Uint8List> Function() read});

/// Opens the picker for a resume and checks it against media.resume_types and media.resume_max_mb first, as the
/// server drops an oversized upload without reading it. Both null when the picker was closed; else a file or a problem.
Future<({ResumeFile? file, String? problem})> pickResumeFile(PublicSettings settings, AppLocalizations l) async {
  final exts = extensionsFor(settings.resumeTypes);
  final PlatformFile? file;
  try {
    file = await FilePicker.pickFile(type: FileType.custom, allowedExtensions: exts);
  } on Exception {
    return (file: null, problem: l.cpFilesOpenFailed);
  }
  if (file == null) return (file: null, problem: null);
  final ext = (file.extension ?? '').toLowerCase();
  final mime = mimeFor(file.name);
  final size = await file.length() ?? 0;
  final String? problem;
  if (!exts.contains(ext) || mime == null) {
    problem = l.jobsResumeType(settings.resumeTypes.join(', '));
  } else if (size > settings.resumeMaxMb * 1024 * 1024) {
    problem = l.jobsResumeTooBig(settings.resumeMaxMb);
  } else if (size == 0) {
    problem = l.jobsResumeEmpty;
  } else {
    problem = null;
  }
  if (problem != null) return (file: null, problem: problem);
  return (file: (name: file.name, mime: mime!, read: file.readAsBytes), problem: null);
}
