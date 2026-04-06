import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/narrative_tables.dart';

part 'narrative_dao.g.dart';

@DriftAccessor(tables: [NarrativeStateTable, NarrativeScenesTable])
class NarrativeDao extends DatabaseAccessor<AppDatabase>
    with _$NarrativeDaoMixin {
  NarrativeDao(super.db);

  Future<NarrativeStateTableData?> getNarrativeState() =>
      (select(narrativeStateTable)..where((t) => t.id.equals(1)))
          .getSingleOrNull();

  Future<void> upsertNarrativeState(NarrativeStateTableCompanion state) =>
      into(narrativeStateTable).insertOnConflictUpdate(state);

  Future<NarrativeScenesTableData?> getScene(int chapter, int scene) =>
      (select(narrativeScenesTable)
            ..where((t) =>
                t.chapter.equals(chapter) & t.sceneNumber.equals(scene)))
          .getSingleOrNull();

  Future<List<NarrativeScenesTableData>> getScenesForChapter(int chapter) =>
      (select(narrativeScenesTable)
            ..where((t) => t.chapter.equals(chapter))
            ..orderBy([(t) => OrderingTerm.asc(t.sceneNumber)]))
          .get();

  Future<int> insertScene(NarrativeScenesTableCompanion scene) =>
      into(narrativeScenesTable).insert(scene);
}
