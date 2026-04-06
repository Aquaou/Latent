import '../entities/kg_node.dart';
import '../entities/kg_edge.dart';

abstract interface class IKgRepository {
  Future<List<KgNode>> getAllNodes();
  Future<KgNode?> getNodeByKey(String conceptKey);
  Future<List<KgEdge>> getAllEdges();
  Future<void> saveNode(KgNode node);
  Future<void> saveNodeProficiency(int nodeId, double proficiency, DateTime lastPracticed);
  Future<List<KgNode>> getPrerequisiteNodes(int nodeId);
  Future<List<KgNode>> getDependentNodes(int nodeId);
}
