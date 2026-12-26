import 'package:serverpod/serverpod.dart';

import '../services/auth_guard.dart';

class StorageEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const int _maxFileBytes = 5 * 1024 * 1024; // 5 MiB

  /// Creates a signed upload description scoped to the authenticated student.
  Future<String?> getUploadDescription(
    Session session, {
    required String folder,
    required String fileName,
    required int contentLength,
  }) async {
    final ctx = await AuthGuard.requireVerifiedStudent(session);
    if (contentLength <= 0 || contentLength > _maxFileBytes) {
      throw ArgumentError('File size must be between 1 byte and 5 MiB.');
    }

    final ext = fileName.split('.').last.toLowerCase();
    const allowedExt = {'jpg', 'jpeg', 'png', 'webp'};
    if (!allowedExt.contains(ext)) {
      throw ArgumentError('Only JPG, PNG, and WebP images are supported.');
    }

    final safeFolder = folder.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '');
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final path =
        'campuses/${ctx.campus.id}/$safeFolder/${ctx.profile.id}_$timestamp.$ext';

    return session.storage.createUploadDescription(
      storageId: 'public',
      path: path,
    );
  }

  Future<bool> verifyUpload(Session session, String path) async {
    await AuthGuard.requireVerifiedStudent(session);
    return session.storage.verifyUpload(
      storageId: 'public',
      path: path,
    );
  }

  Future<String?> getPublicUrl(Session session, String path) async {
    await AuthGuard.requireVerifiedStudent(session);
    final uri = await session.storage.publicDownloadUrl(
      storageId: 'public',
      path: path,
    );
    return uri.toString();
  }
}
