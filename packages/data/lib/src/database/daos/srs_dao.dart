import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/srs_tables.dart';

part 'srs_dao.g.dart';

@DriftAccessor(tables: [SrsCardStateTable, SrsReviewLogTable, FsrsGlobalParamsTable])
class SrsDao extends DatabaseAccessor<AppDatabase> with _$SrsDaoMixin {
  SrsDao(super.db);

  Future<SrsCardStateTableData?> getCardState(int cardId) =>
      (select(srsCardStateTable)..where((t) => t.cardId.equals(cardId)))
          .getSingleOrNull();

  Future<List<SrsCardStateTableData>> getAllStates() =>
      select(srsCardStateTable).get();

  Future<List<SrsCardStateTableData>> getDueStates(int nowMs) =>
      (select(srsCardStateTable)
            ..where((t) =>
                t.state.isNotValue('new') & t.due.isSmallerOrEqualValue(nowMs)))
          .get();

  Future<void> upsertCardState(SrsCardStateTableCompanion state) =>
      into(srsCardStateTable).insertOnConflictUpdate(state);

  Future<int> insertReviewLog(SrsReviewLogTableCompanion log) =>
      into(srsReviewLogTable).insert(log);

  Future<List<SrsReviewLogTableData>> getReviewLog({int? limit}) {
    final query = select(srsReviewLogTable)
      ..orderBy([(t) => OrderingTerm.desc(t.reviewedAt)]);
    if (limit != null) query.limit(limit);
    return query.get();
  }

  Future<int> getReviewCount() =>
      srsReviewLogTable.count().getSingle();

  Future<FsrsGlobalParamsTableData?> getGlobalParams() =>
      (select(fsrsGlobalParamsTable)..where((t) => t.id.equals(1)))
          .getSingleOrNull();

  Future<void> upsertGlobalParams(FsrsGlobalParamsTableCompanion params) =>
      into(fsrsGlobalParamsTable).insertOnConflictUpdate(params);
}
