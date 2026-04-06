import '../entities/srs_card_state.dart';

abstract interface class ISrsRepository {
  Future<SrsCardState?> getCardState(int cardId);
  Future<List<SrsCardState>> getAllStates();
  Future<List<SrsCardState>> getDueStates(DateTime now);
  Future<void> saveCardState(SrsCardState state);
  Future<void> saveReviewLog({
    required int cardId,
    required DateTime reviewedAt,
    required int rating,
    required int scheduledDays,
    required int elapsedDays,
    required SrsState stateBefore,
    required SrsState stateAfter,
  });
  Future<List<Map<String, dynamic>>> getReviewLog({int? limit});
  Future<FsrsGlobalParams> getGlobalParams();
  Future<void> saveGlobalParams(FsrsGlobalParams params);
  Future<int> getReviewCount();
}

/// The 19 FSRS v4 trainable weight parameters.
class FsrsGlobalParams {
  const FsrsGlobalParams({required this.weights, required this.updatedAt});

  /// Default FSRS v4 initial weights from the paper.
  factory FsrsGlobalParams.defaults() => FsrsGlobalParams(
        weights: [
          0.4072, 1.1829, 3.1262, 15.4722,
          7.2102, 0.5316, 1.0651, 0.0589,
          1.5330, 0.1544, 1.0071, 1.9395,
          0.1100, 0.2900, 2.2700, 0.0000,
          2.9898, 0.5100, 0.4300,
        ],
        updatedAt: DateTime.fromMillisecondsSinceEpoch(0),
      );

  final List<double> weights; // w0 .. w18
  final DateTime updatedAt;
}
