import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:campuson_client/campuson_client.dart';

import '../providers/client_provider.dart';

/// Reusable image upload widget backed by Serverpod Cloud Storage.
/// Provides preview, upload progress, retry, and removal controls.
class ImageUploadField extends ConsumerStatefulWidget {
  const ImageUploadField({
    super.key,
    required this.folder,
    this.initialUrl,
    required this.onChanged,
  });

  final String folder;
  final String? initialUrl;
  final ValueChanged<String?> onChanged;

  @override
  ConsumerState<ImageUploadField> createState() => _ImageUploadFieldState();
}

class _ImageUploadFieldState extends ConsumerState<ImageUploadField> {
  String? _uploadedUrl;
  Uint8List? _localBytes;
  bool _uploading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _uploadedUrl = widget.initialUrl;
  }

  Future<void> _pickAndUpload() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1400,
      imageQuality: 85,
    );
    if (picked == null) return;

    final bytes = await picked.readAsBytes();
    setState(() {
      _localBytes = bytes;
      _uploading = true;
      _error = null;
    });

    await _uploadBytes(picked.name, bytes);
  }

  Future<void> _uploadBytes(String fileName, Uint8List bytes) async {
    try {
      final api = ref.read(serverpodClientProvider);
      final description = await api.storage.getUploadDescription(
        folder: widget.folder,
        fileName: fileName,
        contentLength: bytes.lengthInBytes,
      );
      if (description == null) {
        throw StateError('Server did not return an upload description.');
      }

      final uploader = FileUploader(description);
      await uploader.uploadByteData(ByteData.sublistView(bytes));

      final path = _extractPathFromDescription(description);
      if (path != null) {
        await api.storage.verifyUpload(path);
        final publicUrl = await api.storage.getPublicUrl(path);
        setState(() {
          _uploadedUrl = publicUrl;
          _uploading = false;
        });
        widget.onChanged(publicUrl);
      } else {
        setState(() {
          _uploading = false;
          _error = 'Upload succeeded but path could not be resolved.';
        });
      }
    } catch (e) {
      setState(() {
        _uploading = false;
        _error = e.toString();
      });
    }
  }

  String? _extractPathFromDescription(String description) {
    final match = RegExp(r'"path"\s*:\s*"([^"]+)"').firstMatch(description);
    return match?.group(1);
  }

  void _remove() {
    setState(() {
      _uploadedUrl = null;
      _localBytes = null;
      _error = null;
    });
    widget.onChanged(null);
  }

  @override
  Widget build(BuildContext context) {
    final hasPreview = _localBytes != null ||
        (_uploadedUrl != null && _uploadedUrl!.isNotEmpty);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (hasPreview)
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  height: 150,
                  width: double.infinity,
                  child: _localBytes != null
                      ? Image.memory(_localBytes!, fit: BoxFit.cover)
                      : Image.network(_uploadedUrl!, fit: BoxFit.cover),
                ),
              ),
              if (_uploading)
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black45,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    ),
                  ),
                ),
              Positioned(
                top: 8,
                right: 8,
                child: IconButton.filledTonal(
                  onPressed: _uploading ? null : _remove,
                  icon: const Icon(Icons.close_rounded, size: 18),
                ),
              ),
            ],
          )
        else
          OutlinedButton.icon(
            onPressed: _uploading ? null : _pickAndUpload,
            icon: const Icon(Icons.add_photo_alternate_outlined),
            label: const Text('Add Photo (Optional)'),
          ),
        if (_error != null) ...[
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Text(
                  _error!,
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              ),
              if (_localBytes != null)
                TextButton(
                  onPressed: () => _uploadBytes('retry.jpg', _localBytes!),
                  child: const Text('Retry'),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
