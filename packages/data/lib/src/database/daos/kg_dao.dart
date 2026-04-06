import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/kg_tables.dart';

part 'kg_dao.g.dart';

@DriftAccessor(tables: [KgNodesTable, KgEdgesTable])
class KgDao extends DatabaseAccessor<AppDatabase> with _$KgDaoMixin {
  KgDao(super.db);

  Future<List<KgNodesTableData>> getAllNodes() => select(kgNodesTable).get();

  Future<KgNodesTableData?> getNodeByKey(String conceptKey) =>
      (select(kgNodesTable)..where((t) => t.conceptKey.equals(conceptKey)))
          .getSingleOrNull();

  Future<List<KgEdgesTableData>> getAllEdges() => select(kgEdgesTable).get();

  Future<void> upsertNode(KgNodesTableCompanion node) =>
      into(kgNodesTable).insertOnConflictUpdate(node);

  Future<void> updateProficiency(
      int nodeId, double proficiency, int lastPracticedMs) =>
      (update(kgNodesTable)..where((t) => t.id.equals(nodeId))).write(
        KgNodesTableCompanion(
          proficiency: Value(proficiency),
          lastPracticed: Value(lastPracticedMs),
        ),
      );

  Future<int> insertEdge(KgEdgesTableCompanion edge) =>
      into(kgEdgesTable).insert(edge);

  Future<List<KgEdgesTableData>> getEdgesByTarget(int targetId) =>
      (select(kgEdgesTable)..where((t) => t.targetId.equals(targetId))).get();

  Future<List<KgEdgesTableData>> getEdgesBySource(int sourceId) =>
      (select(kgEdgesTable)..where((t) => t.sourceId.equals(sourceId))).get();
}
