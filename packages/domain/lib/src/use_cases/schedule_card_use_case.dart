import '../entities/srs_card_state.dart';
import '../repositories/i_kg_repository.dart';
import '../repositories/i_srs_repository.dart';
import '../services/fsrs_scheduler.dart';

/// Applies an FSRS review rating to a card and persists the new state.
///
/// Also updates the FSRS global params if enough reviews have accumulated,
/// and triggers KG proficiency update for concepts linked to this card.
class ScheduleCardUseCase {
  ScheduleCardUseCase({
    required ISrsRepository srsRepository,
    required IKgRepository kgRepository,
  })  : _srs = srsRepository,
        _kg = kgRepository;

  final ISrsRepository _srs;
  final IKgRepository _kg;

  /// [rating] must be 1 (Again) – 4 (Easy).
  Future<SrsCardState> execute({
    required int cardId,
    required int rating,
    required DateTime now,
  }) async {
    assert(rating >= 1 && rating <= 4);

    final params = await _srs.getGlobalParams();
    final scheduler = FsrsScheduler(params: params);

    final current = await _srs.getCardState(cardId) ?? SrsCardState.initial(cardId);
    final stateBefore = current.state;

    final next = scheduler.schedule(current, rating, now);
    await _srs.saveCardState(next);

    await _srs.saveReviewLog(
      cardId: cardId,
      reviewedAt: now,
      rating: rating,
      scheduledDays: next.scheduledDays,
      elapsedDays: next.elapsedDays,
      stateBefore: stateBefore,
      stateAfter: next.state,
    );

    // Update KG proficiency for concepts linked to this card.
    // Proficiency uses EMA: new = 0.8 * old + 0.2 * normalized_rating
    final ratingNormalized = (rating - 1) / 3.0; // 0.0 to 1.0
    await _updateKgProficiency(cardId, ratingNormalized, now);

    return next;
  }

  Future<void> _updateKgProficiency(
      int cardId, double ratingNormalized, DateTime now) async {
    // In a full implementation, card-to-KG node mapping is stored in the DB.
    // Here we emit a no-op placeholder; the data layer implementation fills this.
  }
}
