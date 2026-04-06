import 'package:domain/domain.dart';
import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../database/tables/srs_tables.dart';

class SrsRepository implements ISrsRepository {
  SrsRepository(this._db);

  final AppDatabase _db;

  @override
  Future<SrsCardState?> getCardState(int cardId) async {
    final row = await _db.srsDao.getCardState(cardId);
    return row == null ? null : _mapState(row);
  }

  @override
  Future<List<SrsCardState>> getAllStates() async {
    final rows = await _db.srsDao.getAllStates();
    return rows.map(_mapState).toList();
  }

  @override
  Future<List<SrsCardState>> getDueStates(DateTime now) async {
    final rows = await _db.srsDao.getDueStates(now.millisecondsSinceEpoch);
    return rows.map(_mapState).toList();
  }

  @override
  Future<void> saveCardState(SrsCardState state) async {
    await _db.srsDao.upsertCardState(SrsCardStateTableCompanion(
      cardId: Value(state.cardId),
      stability: Value(state.stability),
      difficulty: Value(state.difficulty),
      elapsedDays: Value(state.elapsedDays),
      scheduledDays: Value(state.scheduledDays),
      reps: Value(state.reps),
      lapses: Value(state.lapses),
      state: Value(_srsStateToString(state.state)),
      due: Value(state.due.millisecondsSinceEpoch),
      lastReview: Value(state.lastReview?.millisecondsSinceEpoch),
    ));
  }

  @override
  Future<void> saveReviewLog({
    required int cardId,
    required DateTime reviewedAt,
    required int rating,
    required int scheduledDays,
    required int elapsedDays,
    required SrsState stateBefore,
    required SrsState stateAfter,
  }) async {
    await _db.srsDao.insertReviewLog(SrsReviewLogTableCompanion.insert(
      cardId: cardId,
      reviewedAt: reviewedAt.millisecondsSinceEpoch,
      rating: rating,
      scheduledDays: scheduledDays,
      elapsedDays: elapsedDays,
      stateBefore: _srsStateToString(stateBefore),
      stateAfter: _srsStateToString(stateAfter),
    ));
  }

  @override
  Future<List<Map<String, dynamic>>> getReviewLog({int? limit}) async {
    final rows = await _db.srsDao.getReviewLog(limit: limit);
    return rows.map((r) => r.toJson()).toList();
  }

  @override
  Future<FsrsGlobalParams> getGlobalParams() async {
    final row = await _db.srsDao.getGlobalParams();
    if (row == null) return FsrsGlobalParams.defaults();
    return FsrsGlobalParams(
      weights: [
        row.w0, row.w1, row.w2, row.w3, row.w4, row.w5, row.w6,
        row.w7, row.w8, row.w9, row.w10, row.w11, row.w12, row.w13,
        row.w14, row.w15, row.w16, row.w17, row.w18,
      ],
      updatedAt:
          DateTime.fromMillisecondsSinceEpoch(row.updatedAt),
    );
  }

  @override
  Future<void> saveGlobalParams(FsrsGlobalParams params) async {
    final w = params.weights;
    await _db.srsDao.upsertGlobalParams(FsrsGlobalParamsTableCompanion(
      id: const Value(1),
      w0: Value(w[0]), w1: Value(w[1]), w2: Value(w[2]),
      w3: Value(w[3]), w4: Value(w[4]), w5: Value(w[5]),
      w6: Value(w[6]), w7: Value(w[7]), w8: Value(w[8]),
      w9: Value(w[9]), w10: Value(w[10]), w11: Value(w[11]),
      w12: Value(w[12]), w13: Value(w[13]), w14: Value(w[14]),
      w15: Value(w[15]), w16: Value(w[16]), w17: Value(w[17]),
      w18: Value(w[18]),
      updatedAt: Value(params.updatedAt.millisecondsSinceEpoch),
    ));
  }

  @override
  Future<int> getReviewCount() => _db.srsDao.getReviewCount();

  // ---------------------------------------------------------------------------

  SrsCardState _mapState(SrsCardStateTableData row) => SrsCardState(
        cardId: row.cardId,
        stability: row.stability,
        difficulty: row.difficulty,
        elapsedDays: row.elapsedDays,
        scheduledDays: row.scheduledDays,
        reps: row.reps,
        lapses: row.lapses,
        state: _stringToSrsState(row.state),
        due: DateTime.fromMillisecondsSinceEpoch(row.due),
        lastReview: row.lastReview != null
            ? DateTime.fromMillisecondsSinceEpoch(row.lastReview!)
            : null,
      );

  static String _srsStateToString(SrsState s) => switch (s) {
        SrsState.newCard => 'new',
        SrsState.learning => 'learning',
        SrsState.review => 'review',
        SrsState.relearning => 'relearning',
      };

  static SrsState _stringToSrsState(String s) => switch (s) {
        'new' => SrsState.newCard,
        'learning' => SrsState.learning,
        'review' => SrsState.review,
        'relearning' => SrsState.relearning,
        _ => SrsState.newCard,
      };
}
