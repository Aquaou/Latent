import 'package:equatable/equatable.dart';

enum PhonemeStatus { correct, substituted, missing, extra }

class PhonemeAnnotation extends Equatable {
  const PhonemeAnnotation({
    required this.phoneme,
    required this.status,
    this.actual,
    this.wordIndex,
  });

  final String phoneme;
  final PhonemeStatus status;

  /// The phoneme the user actually produced (if substituted).
  final String? actual;

  /// Index of the word this phoneme belongs to in the target sentence.
  final int? wordIndex;

  @override
  List<Object?> get props => [phoneme, status, actual];
}

class PronunciationFeedback extends Equatable {
  const PronunciationFeedback({
    required this.transcript,
    required this.phonemeAnnotations,
    required this.prosodyFlags,
    required this.overallScore,
  });

  final String transcript;
  final List<PhonemeAnnotation> phonemeAnnotations;

  /// Word indices flagged for pacing/stress issues.
  final List<int> prosodyFlags;

  /// 0.0–1.0 overall pronunciation score.
  final double overallScore;

  @override
  List<Object?> get props => [transcript, overallScore];
}
