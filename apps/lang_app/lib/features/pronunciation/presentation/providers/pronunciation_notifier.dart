import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:record/record.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/di/providers.dart';

part 'pronunciation_notifier.g.dart';

class PronunciationData {
  const PronunciationData({
    required this.targetText,
    required this.isRecording,
    required this.isAnalyzing,
    this.feedback,
  });

  final String targetText;
  final bool isRecording;
  final bool isAnalyzing;
  final PronunciationFeedback? feedback;
}

@riverpod
class PronunciationNotifier extends _$PronunciationNotifier {
  final _recorder = AudioRecorder();

  @override
  Future<PronunciationData> build() async {
    ref.onDispose(_recorder.dispose);
    return const PronunciationData(
      targetText: 'Buenos días, ¿cómo estás?',
      isRecording: false,
      isAnalyzing: false,
    );
  }

  Future<void> startRecording() async {
    final current = state.valueOrNull;
    if (current == null || current.isRecording) return;

    if (await _recorder.hasPermission()) {
      await _recorder.start(
        const RecordConfig(encoder: AudioEncoder.pcm16bits, sampleRate: 16000),
        path: '', // will stream, not file
      );
      state = AsyncData(current.copyWith(isRecording: true));
    }
  }

  Future<void> stopRecording() async {
    final current = state.valueOrNull;
    if (current == null || !current.isRecording) return;

    final path = await _recorder.stop();
    state = AsyncData(current.copyWith(
        isRecording: false, isAnalyzing: true));

    try {
      final whisper = await ref.read(whisperServiceProvider.future);
      // In a real implementation, read the PCM file and pass to whisper.
      // Placeholder:
      final result = await whisper.transcribe(
        [],
        languageCode: 'es',
      );

      state = AsyncData(current.copyWith(
        isRecording: false,
        isAnalyzing: false,
        feedback: PronunciationFeedback(
          transcript: result.transcript,
          phonemeAnnotations: const [],
          prosodyFlags: const [],
          overallScore: 1.0,
        ),
      ));
    } catch (e) {
      state = AsyncData(current.copyWith(
          isRecording: false, isAnalyzing: false));
    }
  }
}

extension _PD on PronunciationData {
  PronunciationData copyWith({
    String? targetText,
    bool? isRecording,
    bool? isAnalyzing,
    PronunciationFeedback? feedback,
  }) =>
      PronunciationData(
        targetText: targetText ?? this.targetText,
        isRecording: isRecording ?? this.isRecording,
        isAnalyzing: isAnalyzing ?? this.isAnalyzing,
        feedback: feedback ?? this.feedback,
      );
}
