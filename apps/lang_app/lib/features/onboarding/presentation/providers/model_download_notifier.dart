import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'model_download_notifier.g.dart';

enum ModelDownloadStatus { idle, downloading, verifying, complete, error }

class ModelDownloadState {
  const ModelDownloadState({
    this.llmProgress,
    this.asrProgress,
    this.llmStatus = ModelDownloadStatus.idle,
    this.asrStatus = ModelDownloadStatus.idle,
    this.llmSize = '~2.3 GB',
    this.asrSize = '~145 MB',
    this.error,
  });

  final double? llmProgress;
  final double? asrProgress;
  final ModelDownloadStatus llmStatus;
  final ModelDownloadStatus asrStatus;
  final String llmSize;
  final String asrSize;
  final String? error;

  bool get isIdle =>
      llmStatus == ModelDownloadStatus.idle &&
      asrStatus == ModelDownloadStatus.idle;

  bool get isDownloading =>
      llmStatus == ModelDownloadStatus.downloading ||
      asrStatus == ModelDownloadStatus.downloading;

  bool get isComplete =>
      llmStatus == ModelDownloadStatus.complete &&
      asrStatus == ModelDownloadStatus.complete;

  ModelDownloadState copyWith({
    double? llmProgress,
    double? asrProgress,
    ModelDownloadStatus? llmStatus,
    ModelDownloadStatus? asrStatus,
    String? llmSize,
    String? asrSize,
    String? error,
  }) =>
      ModelDownloadState(
        llmProgress: llmProgress ?? this.llmProgress,
        asrProgress: asrProgress ?? this.asrProgress,
        llmStatus: llmStatus ?? this.llmStatus,
        asrStatus: asrStatus ?? this.asrStatus,
        llmSize: llmSize ?? this.llmSize,
        asrSize: asrSize ?? this.asrSize,
        error: error,
      );
}

@riverpod
class ModelDownloadNotifier extends _$ModelDownloadNotifier {
  // Model download URLs — replace with your CDN or HuggingFace direct-download links.
  // These are placeholders.
  static const _llmUrl = 'https://your-cdn.example.com/models/llm-q4km.gguf';
  static const _asrUrl = 'https://your-cdn.example.com/models/whisper-base.bin';
  static const _llmSha256 = 'REPLACE_WITH_ACTUAL_SHA256';
  static const _asrSha256 = 'REPLACE_WITH_ACTUAL_SHA256';

  @override
  ModelDownloadState build() => const ModelDownloadState();

  Future<void> startDownload() async {
    final dir = await getApplicationSupportDirectory();
    final modelsDir = Directory('${dir.path}/models');
    if (!modelsDir.existsSync()) modelsDir.createSync(recursive: true);

    await Future.wait([
      _downloadModel(
        url: _llmUrl,
        destPath: '${modelsDir.path}/llm.gguf',
        expectedSha256: _llmSha256,
        onProgress: (p) => state = state.copyWith(
          llmProgress: p,
          llmStatus: ModelDownloadStatus.downloading,
        ),
        onVerifying: () => state = state.copyWith(
          llmStatus: ModelDownloadStatus.verifying,
        ),
        onComplete: () => state = state.copyWith(
          llmStatus: ModelDownloadStatus.complete,
        ),
        onError: (e) => state = state.copyWith(
          llmStatus: ModelDownloadStatus.error,
          error: e,
        ),
      ),
      _downloadModel(
        url: _asrUrl,
        destPath: '${modelsDir.path}/whisper.bin',
        expectedSha256: _asrSha256,
        onProgress: (p) => state = state.copyWith(
          asrProgress: p,
          asrStatus: ModelDownloadStatus.downloading,
        ),
        onVerifying: () => state = state.copyWith(
          asrStatus: ModelDownloadStatus.verifying,
        ),
        onComplete: () => state = state.copyWith(
          asrStatus: ModelDownloadStatus.complete,
        ),
        onError: (e) => state = state.copyWith(
          asrStatus: ModelDownloadStatus.error,
          error: e,
        ),
      ),
    ]);
  }

  Future<void> _downloadModel({
    required String url,
    required String destPath,
    required String expectedSha256,
    required void Function(double) onProgress,
    required void Function() onVerifying,
    required void Function() onComplete,
    required void Function(String) onError,
  }) async {
    try {
      final file = File(destPath);
      final dio = Dio();

      // Resume support: check existing file size for Range header.
      final existingBytes = file.existsSync() ? file.lengthSync() : 0;
      final options = existingBytes > 0
          ? Options(headers: {'Range': 'bytes=$existingBytes-'})
          : null;

      await dio.download(
        url,
        destPath,
        options: options,
        deleteOnError: false,
        onReceiveProgress: (received, total) {
          if (total > 0) {
            onProgress((existingBytes + received) / (existingBytes + total));
          }
        },
      );

      onVerifying();
      final valid = await _verifySha256(file, expectedSha256);
      if (!valid) {
        file.deleteSync();
        onError('Checksum mismatch. Download corrupted.');
        return;
      }

      onComplete();
    } catch (e) {
      onError('Download failed: $e');
    }
  }

  Future<bool> _verifySha256(File file, String expected) async {
    if (expected == 'REPLACE_WITH_ACTUAL_SHA256') return true; // dev bypass
    final bytes = await file.readAsBytes();
    final digest = sha256.convert(bytes);
    return digest.toString() == expected;
  }
}
