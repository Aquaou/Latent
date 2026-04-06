import 'package:domain/domain.dart';

import '../database/app_database.dart';
import '../database/tables/kg_tables.dart';

class KgRepository implements IKgRepository {
  KgRepository(this._db);

  final AppDatabase _db;

  @override
  Future<List<KgNode>> getAllNodes() async {
    final rows = await _db.kgDao.getAllNodes();
    return rows.map(_mapNode).toList();
  }

  @override
  Future<KgNode?> getNodeByKey(String conceptKey) async {
    final row = await _db.kgDao.getNodeByKey(conceptKey);
    return row == null ? null : _mapNode(row);
  }

  @override
  Future<List<KgEdge>> getAllEdges() async {
    final rows = await _db.kgDao.getAllEdges();
    return rows.map(_mapEdge).toList();
  }

  @override
  Future<void> saveNode(KgNode node) async {
    await _db.kgDao.upsertNode(KgNodesTableCompanion.insert(
      conceptType: node.conceptType.name,
      conceptKey: node.conceptKey,
      label: node.label,
    ));
  }

  @override
  Future<void> saveNodeProficiency(
      int nodeId, double proficiency, DateTime lastPracticed) async {
    await _db.kgDao.updateProficiency(
        nodeId, proficiency, lastPracticed.millisecondsSinceEpoch);
  }

  @override
  Future<List<KgNode>> getPrerequisiteNodes(int nodeId) async {
    final edges = await _db.kgDao.getEdgesByTarget(nodeId);
    final prereqEdges =
        edges.where((e) => e.edgeType == 'prerequisite').toList();
    final nodes = await Future.wait(
        prereqEdges.map((e) => _db.kgDao.getAllNodes().then((all) =>
            all.where((n) => n.id == e.sourceId).firstOrNull)));
    return nodes.whereType<KgNodesTableData>().map(_mapNode).toList();
  }

  @override
  Future<List<KgNode>> getDependentNodes(int nodeId) async {
    final edges = await _db.kgDao.getEdgesBySource(nodeId);
    final reinforceEdges =
        edges.where((e) => e.edgeType == 'reinforces').toList();
    final allNodes = await _db.kgDao.getAllNodes();
    final nodeMap = {for (final n in allNodes) n.id: n};
    return reinforceEdges
        .map((e) => nodeMap[e.targetId])
        .whereType<KgNodesTableData>()
        .map(_mapNode)
        .toList();
  }

  KgNode _mapNode(KgNodesTableData row) => KgNode(
        id: row.id,
        conceptType: _parseNodeType(row.conceptType),
        conceptKey: row.conceptKey,
        label: row.label,
        proficiency: row.proficiency,
        lastPracticed: row.lastPracticed != null
            ? DateTime.fromMillisecondsSinceEpoch(row.lastPracticed!)
            : null,
      );

  KgEdge _mapEdge(KgEdgesTableData row) => KgEdge(
        id: row.id,
        sourceId: row.sourceId,
        targetId: row.targetId,
        edgeType: _parseEdgeType(row.edgeType),
        weight: row.weight,
      );

  static KgNodeType _parseNodeType(String s) => switch (s) {
        'phoneme' => KgNodeType.phoneme,
        'word' => KgNodeType.word,
        'grammar_rule' => KgNodeType.grammarRule,
        'cluster' => KgNodeType.cluster,
        _ => KgNodeType.skill,
      };

  static KgEdgeType _parseEdgeType(String s) => switch (s) {
        'prerequisite' => KgEdgeType.prerequisite,
        'co_occurs' => KgEdgeType.coOccurs,
        'reinforces' => KgEdgeType.reinforces,
        'blocks' => KgEdgeType.blocks,
        _ => KgEdgeType.coOccurs,
      };
}
