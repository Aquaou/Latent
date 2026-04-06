import '../entities/pronunciation_feedback.dart';
import '../services/i_whisper_service.dart';

/// Analyzes pronunciation by comparing Whisper's transcription output
/// against the expected phoneme sequence from the CMU Pronouncing Dictionary.
///
/// The phoneme dictionary is passed in as a pre-parsed Map<word, List<phoneme>>.
/// The dictionary is loaded once at app startup from the bundled asset file.
class PronunciationAnalyzer {
  PronunciationAnalyzer({required Map<String, List<String>> phonemeDict})
      : _dict = phonemeDict;

  final Map<String, List<String>> _dict;

  /// Analyzes [result] against [targetText] and returns pronunciation feedback.
  PronunciationFeedback analyze({
    required String targetText,
    required WhisperResult result,
    List<int>? nativeAudioDurationsMs, // per-word expected durations
  }) {
    final targetWords =
        targetText.toLowerCase().split(RegExp(r'\W+')).where((w) => w.isNotEmpty).toList();
    final transcribedWords = result.transcript
        .toLowerCase()
        .split(RegExp(r'\W+'))
        .where((w) => w.isNotEmpty)
        .toList();

    final annotations = <PhonemeAnnotation>[];
    final prosodyFlags = <int>[];

    for (int i = 0; i < targetWords.length; i++) {
      final targetWord = targetWords[i];
      final transcribedWord = i < transcribedWords.length ? transcribedWords[i] : null;

      final expectedPhonemes = _dict[targetWord] ?? <String>[];
      final actualPhonemes = transcribedWord != null ? (_dict[transcribedWord] ?? <String>[]) : <String>[];

      // Levenshtein alignment on phoneme sequences.
      final wordAnnotations = _alignPhonemes(
        expected: expectedPhonemes,
        actual: actualPhonemes,
        wordIndex: i,
      );
      annotations.addAll(wordAnnotations);

      // Prosody check: word duration vs. expected.
      if (nativeAudioDurationsMs != null && i < nativeAudioDurationsMs.length) {
        final segment = result.segments.firstWhere(
          (s) => s.text.toLowerCase().contains(targetWord),
          orElse: () => const WhisperSegment(
              text: '', startMs: 0, endMs: 0, confidence: 0),
        );
        final actualDurationMs = segment.endMs - segment.startMs;
        final expectedDurationMs = nativeAudioDurationsMs[i];
        if (expectedDurationMs > 0) {
          final ratio = actualDurationMs / expectedDurationMs;
          if (ratio < 0.6 || ratio > 1.4) {
            prosodyFlags.add(i);
          }
        }
      }
    }

    final correctCount =
        annotations.where((a) => a.status == PhonemeStatus.correct).length;
    final total = annotations.length;
    final score = total == 0 ? 1.0 : correctCount / total;

    return PronunciationFeedback(
      transcript: result.transcript,
      phonemeAnnotations: annotations,
      prosodyFlags: prosodyFlags,
      overallScore: score,
    );
  }

  List<PhonemeAnnotation> _alignPhonemes({
    required List<String> expected,
    required List<String> actual,
    required int wordIndex,
  }) {
    // Classic Levenshtein DP alignment.
    final m = expected.length;
    final n = actual.length;

    // dp[i][j] = edit distance between expected[0..i] and actual[0..j]
    final dp = List.generate(m + 1, (i) => List.filled(n + 1, 0));
    for (int i = 0; i <= m; i++) dp[i][0] = i;
    for (int j = 0; j <= n; j++) dp[0][j] = j;

    for (int i = 1; i <= m; i++) {
      for (int j = 1; j <= n; j++) {
        if (expected[i - 1] == actual[j - 1]) {
          dp[i][j] = dp[i - 1][j - 1];
        } else {
          dp[i][j] = 1 +
              [dp[i - 1][j - 1], dp[i - 1][j], dp[i][j - 1]]
                  .reduce((a, b) => a < b ? a : b);
        }
      }
    }

    // Traceback to produce per-phoneme annotations.
    final result = <PhonemeAnnotation>[];
    int i = m, j = n;
    while (i > 0 || j > 0) {
      if (i > 0 && j > 0 && expected[i - 1] == actual[j - 1]) {
        result.insert(
          0,
          PhonemeAnnotation(
            phoneme: expected[i - 1],
            status: PhonemeStatus.correct,
            wordIndex: wordIndex,
          ),
        );
        i--;
        j--;
      } else if (j > 0 &&
          (i == 0 || dp[i][j - 1] <= dp[i - 1][j - 1] && dp[i][j - 1] <= dp[i - 1][j])) {
        // Extra phoneme produced by learner
        result.insert(
          0,
          PhonemeAnnotation(
            phoneme: actual[j - 1],
            status: PhonemeStatus.extra,
            wordIndex: wordIndex,
          ),
        );
        j--;
      } else if (i > 0 &&
          (j == 0 || dp[i - 1][j] <= dp[i - 1][j - 1] && dp[i - 1][j] <= dp[i][j - 1])) {
        // Missing phoneme
        result.insert(
          0,
          PhonemeAnnotation(
            phoneme: expected[i - 1],
            status: PhonemeStatus.missing,
            wordIndex: wordIndex,
          ),
        );
        i--;
      } else {
        // Substitution
        result.insert(
          0,
          PhonemeAnnotation(
            phoneme: expected[i - 1],
            status: PhonemeStatus.substituted,
            actual: actual[j - 1],
            wordIndex: wordIndex,
          ),
        );
        i--;
        j--;
      }
    }

    return result;
  }
}
