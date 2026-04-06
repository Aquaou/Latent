import 'package:equatable/equatable.dart';

enum SrsState { newCard, learning, review, relearning }

/// FSRS v4 per-card state. All fields correspond directly to the FSRS algorithm.
class SrsCardState extends Equatable {
  const SrsCardState({
    required this.cardId,
    required this.stability,
    required this.difficulty,
    required this.elapsedDays,
    required this.scheduledDays,
    required this.reps,
    required this.lapses,
    required this.state,
    required this.due,
    this.lastReview,
  });

  /// Default state for a brand new card.
  factory SrsCardState.initial(int cardId) => SrsCardState(
        cardId: cardId,
        stability: 0.0,
        difficulty: 0.3,
        elapsedDays: 0,
        scheduledDays: 0,
        reps: 0,
        lapses: 0,
        state: SrsState.newCard,
        due: DateTime.now(),
      );

  final int cardId;

  /// S in FSRS — how long a memory lasts (in days).
  final double stability;

  /// D in FSRS — inherent difficulty of the item (0–1).
  final double difficulty;

  final int elapsedDays;
  final int scheduledDays;
  final int reps;
  final int lapses;
  final SrsState state;
  final DateTime due;
  final DateTime? lastReview;

  /// Retrievability at a given elapsed-days value using the FSRS formula:
  /// R(t,S) = (1 + FACTOR * t / S) ^ DECAY
  /// where FACTOR = 19/81, DECAY = -0.5
  double retrievability(int daysElapsed) {
    const decay = -0.5;
    const factor = 19.0 / 81.0;
    if (stability == 0) return 0.0;
    return (1 + factor * daysElapsed / stability).clamp(0.0, 1.0).toDouble()
        .let((r) => r < 0 ? 0.0 : r);
  }

  SrsCardState copyWith({
    double? stability,
    double? difficulty,
    int? elapsedDays,
    int? scheduledDays,
    int? reps,
    int? lapses,
    SrsState? state,
    DateTime? due,
    DateTime? lastReview,
  }) =>
      SrsCardState(
        cardId: cardId,
        stability: stability ?? this.stability,
        difficulty: difficulty ?? this.difficulty,
        elapsedDays: elapsedDays ?? this.elapsedDays,
        scheduledDays: scheduledDays ?? this.scheduledDays,
        reps: reps ?? this.reps,
        lapses: lapses ?? this.lapses,
        state: state ?? this.state,
        due: due ?? this.due,
        lastReview: lastReview ?? this.lastReview,
      );

  @override
  List<Object?> get props => [cardId, stability, difficulty, state, due];
}

extension _DoubleExt on double {
  T let<T>(T Function(double) fn) => fn(this);
}
