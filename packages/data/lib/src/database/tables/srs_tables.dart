import 'package:drift/drift.dart';

import 'cards_table.dart';

class SrsCardStateTable extends Table {
  @override
  String get tableName => 'srs_card_state';

  IntColumn get cardId =>
      integer().references(CardsTable, #id)();

  RealColumn get stability => real().withDefault(const Constant(0.0))();
  RealColumn get difficulty => real().withDefault(const Constant(0.3))();
  IntColumn get elapsedDays => integer().withDefault(const Constant(0))();
  IntColumn get scheduledDays => integer().withDefault(const Constant(0))();
  IntColumn get reps => integer().withDefault(const Constant(0))();
  IntColumn get lapses => integer().withDefault(const Constant(0))();
  TextColumn get state =>
      text().withDefault(const Constant('new'))(); // new|learning|review|relearning
  IntColumn get due => integer()(); // Unix timestamp ms
  IntColumn get lastReview => integer().nullable()(); // Unix timestamp ms

  @override
  Set<Column> get primaryKey => {cardId};
}

class SrsReviewLogTable extends Table {
  @override
  String get tableName => 'srs_review_log';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get cardId =>
      integer().references(CardsTable, #id)();
  IntColumn get reviewedAt => integer()(); // Unix timestamp ms
  IntColumn get rating => integer()(); // 1-4
  IntColumn get scheduledDays => integer()();
  IntColumn get elapsedDays => integer()();
  TextColumn get stateBefore => text()();
  TextColumn get stateAfter => text()();
}

class FsrsGlobalParamsTable extends Table {
  @override
  String get tableName => 'fsrs_global_params';

  IntColumn get id => integer().withDefault(const Constant(1))();

  // 19 FSRS v4 weight parameters
  RealColumn get w0 => real().withDefault(const Constant(0.4072))();
  RealColumn get w1 => real().withDefault(const Constant(1.1829))();
  RealColumn get w2 => real().withDefault(const Constant(3.1262))();
  RealColumn get w3 => real().withDefault(const Constant(15.4722))();
  RealColumn get w4 => real().withDefault(const Constant(7.2102))();
  RealColumn get w5 => real().withDefault(const Constant(0.5316))();
  RealColumn get w6 => real().withDefault(const Constant(1.0651))();
  RealColumn get w7 => real().withDefault(const Constant(0.0589))();
  RealColumn get w8 => real().withDefault(const Constant(1.5330))();
  RealColumn get w9 => real().withDefault(const Constant(0.1544))();
  RealColumn get w10 => real().withDefault(const Constant(1.0071))();
  RealColumn get w11 => real().withDefault(const Constant(1.9395))();
  RealColumn get w12 => real().withDefault(const Constant(0.1100))();
  RealColumn get w13 => real().withDefault(const Constant(0.2900))();
  RealColumn get w14 => real().withDefault(const Constant(2.2700))();
  RealColumn get w15 => real().withDefault(const Constant(0.0000))();
  RealColumn get w16 => real().withDefault(const Constant(2.9898))();
  RealColumn get w17 => real().withDefault(const Constant(0.5100))();
  RealColumn get w18 => real().withDefault(const Constant(0.4300))();

  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}
