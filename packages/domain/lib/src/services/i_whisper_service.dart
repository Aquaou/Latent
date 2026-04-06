/// Interface for the on-device ASR service.
/// The implementation lives in the whisper_flutter plugin package.
abstract interface class IWhisperService {
  Future<void> loadModel(String modelPath);

  /// Transcribes raw PCM audio (Float32, 16 kHz, mono) in the target language.
  Future<WhisperResult> transcribe(
    List<double> pcmData, {
    required String languageCode,
  });

  Future<void> dispose();
  bool get isModelLoaded;
}

class WhisperResult {
  const WhisperResult({
    required this.transcript,
    required this.segments,
  });

  final String transcript;

  /// Word-level segments with timing for phoneme alignment.
  final List<WhisperSegment> segments;
}

class WhisperSegment {
  const WhisperSegment({
    required this.text,
    required this.startMs,
    required this.endMs,
    required this.confidence,
  });

  final String text;
  final int startMs;
  final int endMs;

  /// Whisper's log-probability based confidence (0–1 approximation).
  final double confidence;
}
