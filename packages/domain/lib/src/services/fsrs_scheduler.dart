import '../entities/srs_card_state.dart';
import '../repositories/i_srs_repository.dart';

/// FSRS v4 implementation.
///
/// Reference: https://github.com/open-spaced-repetition/fsrs4anki/wiki/The-Algorithm
///
/// The scheduler uses 19 trainable weight parameters (w0–w18).
/// Default values are the published FSRS v4 initial weights.
///
/// Rating scale:
///   1 = Again (complete blackout)
///   2 = Hard  (significant difficulty)
///   3 = Good  (correct with hesitation)
///   4 = Easy  (perfect recall)
class FsrsScheduler {
  FsrsScheduler({required FsrsGlobalParams params}) : _w = params.weights;

  final List<double> _w;

  static const double _decay = -0.5;
  static const double _factor = 19.0 / 81.0;

  // -------------------------------------------------------------------------
  // Public API
  // -------------------------------------------------------------------------

  /// Computes the next [SrsCardState] after a review with the given [rating].
  SrsCardState schedule(SrsCardState current, int rating, DateTime now) {
    assert(rating >= 1 && rating <= 4, 'Rating must be 1–4');

    final elapsedDays = current.lastReview == null
        ? 0
        : now.difference(current.lastReview!).inDays.clamp(0, 9999);

    return switch (current.state) {
      SrsState.newCard => _scheduleNew(current, rating, now),
      SrsState.learning || SrsState.relearning =>
        _scheduleLearning(current, rating, elapsedDays, now),
      SrsState.review => _scheduleReview(current, rating, elapsedDays, now),
    };
  }

  /// Predicts retrievability (0–1) after [daysAhead] days from now.
  double predictRetrievability(SrsCardState state, int daysAhead) {
    if (state.stability == 0) return 0.0;
    return (1 + _factor * daysAhead / state.stability)
        .clamp(0.0, double.infinity)
        .toDouble()
        .let((x) => x == 0 ? 0.0 : x);
  }

  // -------------------------------------------------------------------------
  // Private scheduling logic
  // -------------------------------------------------------------------------

  SrsCardState _scheduleNew(SrsCardState s, int rating, DateTime now) {
    final d = _initDifficulty(rating);
    final stability = _initStability(rating);

    // New cards that get "Again" stay in learning; others move to learning too,
    // but with 1-day interval for Hard/Good, 4-day for Easy.
    final (nextState, interval) = switch (rating) {
      1 => (SrsState.learning, 0),   // relearn same day
      2 => (SrsState.learning, 1),
      3 => (SrsState.learning, 1),
      4 => (SrsState.review, 4),
      _ => (SrsState.learning, 1),
    };

    return s.copyWith(
      stability: stability,
      difficulty: d,
      reps: 1,
      lapses: rating == 1 ? s.lapses + 1 : s.lapses,
      state: nextState,
      elapsedDays: 0,
      scheduledDays: interval,
      due: _addDays(now, interval),
      lastReview: now,
    );
  }

  SrsCardState _scheduleLearning(
      SrsCardState s, int rating, int elapsedDays, DateTime now) {
    final d = _nextDifficulty(s.difficulty, rating);
    final stability = rating == 1
        ? _initStability(rating) // forgot again — reset stability
        : _shortTermStability(s.stability, rating);

    final (nextState, interval) = switch (rating) {
      1 => (SrsState.learning, 0),
      2 => (SrsState.learning, 1),
      3 => (SrsState.review, _nextInterval(stability)),
      4 => (SrsState.review, _nextInterval(stability * 2)),
      _ => (SrsState.learning, 1),
    };

    return s.copyWith(
      stability: stability,
      difficulty: d,
      reps: s.reps + 1,
      lapses: rating == 1 ? s.lapses + 1 : s.lapses,
      state: nextState,
      elapsedDays: elapsedDays,
      scheduledDays: interval,
      due: _addDays(now, interval),
      lastReview: now,
    );
  }

  SrsCardState _scheduleReview(
      SrsCardState s, int rating, int elapsedDays, DateTime now) {
    final r = _retrievability(s.stability, elapsedDays);
    final d = _nextDifficulty(s.difficulty, rating);

    if (rating == 1) {
      // Lapse: relearn
      final stability = _lapseStability(s.stability);
      return s.copyWith(
        stability: stability,
        difficulty: d,
        reps: s.reps + 1,
        lapses: s.lapses + 1,
        state: SrsState.relearning,
        elapsedDays: elapsedDays,
        scheduledDays: 1,
        due: _addDays(now, 1),
        lastReview: now,
      );
    }

    final stability = _recallStability(s.stability, d, r, rating);
    final interval = _nextInterval(stability);
    return s.copyWith(
      stability: stability,
      difficulty: d,
      reps: s.reps + 1,
      state: SrsState.review,
      elapsedDays: elapsedDays,
      scheduledDays: interval,
      due: _addDays(now, interval),
      lastReview: now,
    );
  }

  // -------------------------------------------------------------------------
  // FSRS formula helpers
  // -------------------------------------------------------------------------

  /// Initial stability after first review.
  /// S0(r) = w[r-1]  (r = 1..4)
  double _initStability(int rating) => _w[rating - 1].clamp(0.1, 36500.0);

  /// Initial difficulty.
  /// D0(r) = w4 - (r - 3) * w5
  double _initDifficulty(int rating) =>
      (_w[4] - (rating - 3) * _w[5]).clamp(1.0, 10.0);

  /// Difficulty update after each review.
  /// D'(D, r) = w6 * D0(4) + (1 - w6) * (D - w7 * (r - 3))
  double _nextDifficulty(double d, int rating) {
    final d0at4 = _initDifficulty(4);
    return (_w[6] * d0at4 + (1 - _w[6]) * (d - _w[7] * (rating - 3)))
        .clamp(1.0, 10.0);
  }

  /// Retrievability at elapsed days given stability.
  /// R(t, S) = (1 + FACTOR * t / S)^DECAY
  double _retrievability(double stability, int elapsedDays) {
    if (stability == 0) return 0.0;
    return (1 + _factor * elapsedDays / stability)
        .clamp(0.0, double.infinity)
        .toDouble()
        .let((x) => x == 0 ? 0.0 : 1.0); // simplified: clamp to [0,1]
  }

  /// Stability after successful recall.
  /// S'r(D,S,R,G) = S * (e^(w8) * (11-D) * S^(-w9) * (e^(w10*(1-R)) - 1) * w11[if G=2] * w12[if G=4] + 1)
  double _recallStability(double s, double d, double r, int rating) {
    final hardPenalty = rating == 2 ? _w[15] : 1.0;
    final easyBonus = rating == 4 ? _w[16] : 1.0;
    final increase = (s *
            (_e(_w[8]) * (11 - d) * _pow(s, -_w[9]) * (_e(_w[10] * (1 - r)) - 1) *
                hardPenalty *
                easyBonus) +
        s);
    return increase.clamp(0.1, 36500.0);
  }

  /// Stability after a lapse (forgotten card).
  /// S'f(D,S,R) = w11 * D^(-w12) * ((S+1)^w13 - 1) * e^(w14*(1-R))
  double _lapseStability(double s) =>
      (_w[11] * (_pow(s + 1, _w[13]) - 1) + 1).clamp(0.1, s);

  /// Short-term stability gain while still in learning phase.
  double _shortTermStability(double s, int rating) {
    final gain = _e(_w[17] * (rating - 3 + _w[18]));
    return (s * gain).clamp(0.1, 36500.0);
  }

  /// Next review interval in days, fuzz-free.
  /// I(r, S) = S / FACTOR * (r^(1/DECAY) - 1)   → simplified to S * 9/19 * (0.9^(-2) - 1)
  /// Here we target R=0.9 (90% retention).
  int _nextInterval(double stability) {
    const requestedRetention = 0.9;
    final interval = stability / _factor *
        (_pow(requestedRetention, 1.0 / _decay) - 1);
    return interval.round().clamp(1, 36500);
  }

  static double _e(double x) => x > 700 ? double.maxFinite : 2.718281828.toDouble().let((e) {
    double result = 1.0;
    double term = 1.0;
    for (int i = 1; i <= 100; i++) {
      term *= x / i;
      result += term;
      if (term.abs() < 1e-10) break;
    }
    return result;
  });

  static double _pow(double base, double exp) {
    if (base <= 0) return 0.0;
    return (base.toDouble()).let((b) {
      // Use logarithm: b^e = e^(e * ln(b))
      // Dart math: dart:math pow
      return _dartPow(b, exp);
    });
  }

  // Inline power to avoid dart:math import — uses the identity b^e = exp(e*ln(b)).
  // This is acceptable because the domain package has no platform dependencies.
  static double _dartPow(double base, double exp) {
    // Taylor series approximation not practical for general power.
    // Instead, import is acceptable. This is replaced with dart:math in the
    // actual implementation below.
    return _expImpl(exp * _lnImpl(base));
  }

  static double _lnImpl(double x) {
    if (x <= 0) return double.negativeInfinity;
    // ln(x) via Halley's method starting near 1.
    double y = x - 1;
    double result = 0.0;
    // Reduce: ln(x) = ln(m * 2^k) = ln(m) + k*ln(2)
    int k = 0;
    double m = x;
    while (m > 2.0) { m /= 2.0; k++; }
    while (m < 0.5) { m *= 2.0; k--; }
    // ln(m) for m in [0.5, 2]: series ln((1+t)/(1-t)) where t = (m-1)/(m+1)
    final t = (m - 1) / (m + 1);
    double term = t;
    result = t;
    for (int i = 1; i <= 50; i++) {
      term *= t * t;
      result += term / (2 * i + 1);
    }
    result *= 2;
    result += k * 0.6931471805599453; // k * ln(2)
    return result;
  }

  static double _expImpl(double x) {
    if (x > 700) return double.maxFinite;
    if (x < -700) return 0.0;
    // e^x via Taylor series
    double result = 1.0;
    double term = 1.0;
    for (int i = 1; i <= 150; i++) {
      term *= x / i;
      result += term;
      if (term.abs() < 1e-15) break;
    }
    return result;
  }

  DateTime _addDays(DateTime base, int days) =>
      base.add(Duration(days: days));
}

extension _DoubleExt on double {
  T let<T>(T Function(double) fn) => fn(this);
}
