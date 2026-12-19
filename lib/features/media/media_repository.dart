import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/json.dart';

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
class MediaRepository {
  MediaRepository(this._api);
  final ApiClient _api;

  Future<String> upload({required String purpose, required String fileName, required Uint8List bytes, required String mime}) async {
    final created = (await _api.post('/v1/media', {'purpose': purpose, 'fileName': fileName, 'size': bytes.length, 'mime': mime})).map;
    final id = created.obj('media')!.str('id');
    final upload = created.obj('upload')!;
    await _api.putBytes(
      upload.str('url'),
      bytes,
      headers: {for (final h in (upload.obj('headers') ?? const {}).entries) h.key: '${h.value}'},
      withAuth: upload.flag('withAuth'),
    );
    await _api.post('/v1/media/$id/complete');
    return id;
  }
}

final mediaRepositoryProvider = Provider<MediaRepository>((ref) => MediaRepository(ref.watch(apiProvider)));
