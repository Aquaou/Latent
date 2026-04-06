import '../entities/kg_node.dart';
import '../entities/kg_edge.dart';
import '../repositories/i_card_repository.dart';
import '../repositories/i_kg_repository.dart';
import '../repositories/i_narrative_repository.dart';

/// Generates the new-card pool for a session using knowledge graph traversal.
///
/// Algorithm (modified Dijkstra from narrative goals):
///   1. Get goal nodes from the current narrative scene's required skills.
///   2. Walk backwards through prerequisite edges to find the frontier:
///      nodes whose prerequisites are met (proficiency >= threshold)
///      but whose own proficiency is below target.
///   3. Score each frontier node: (1 - proficiency) * recency_penalty * narrative_relevance.
///   4. Return top N card IDs from the highest-scored clusters.
class GenerateLessonUseCase {
  GenerateLessonUseCase({
    required IKgRepository kgRepository,
    required ICardRepository cardRepository,
    required INarrativeRepository narrativeRepository,
  })  : _kg = kgRepository,
        _cards = cardRepository,
        _narrative = narrativeRepository;

  final IKgRepository _kg;
  final ICardRepository _cards;
  final INarrativeRepository _narrative;

  static const double _prerequisiteThreshold = 0.6;
  static const double _masteryThreshold = 0.85;
  static const int _coldStartCardCount = 20;
  static const int _defaultPoolSize = 20;

  Future<List<int>> execute({int poolSize = _defaultPoolSize}) async {
    final allNodes = await _kg.getAllNodes();
    final allEdges = await _kg.getAllEdges();
    final narrativeState = await _narrative.getNarrativeState();

    // Cold start: not enough nodes have been practiced yet.
    final practicedNodes = allNodes.where((n) => n.proficiency > 0).length;
    if (practicedNodes < 5) {
      final newCards = await _cards.getNewCards(limit: _coldStartCardCount);
      return newCards.map((c) => c.id).toList();
    }

    // Build adjacency list for backward traversal (prerequisite edges only).
    final prereqEdges = allEdges
        .where((e) => e.edgeType == KgEdgeType.prerequisite)
        .toList();

    // Get goal nodes from current scene's required skills.
    final currentScene = await _narrative.getScene(
      narrativeState.currentChapter,
      narrativeState.currentScene,
    );
    final goalKeys = currentScene?.requiredSkillKeys ?? [];

    final goalNodes = allNodes
        .where((n) => goalKeys.contains(n.conceptKey))
        .toList();

    // If no narrative goals, fall back to all under-mastered nodes.
    final candidates = goalNodes.isEmpty
        ? allNodes.where((n) => n.proficiency < _masteryThreshold).toList()
        : _findFrontierNodes(goalNodes, allNodes, prereqEdges);

    // Score and sort.
    final scored = candidates
        .where((n) => n.proficiency < _masteryThreshold)
        .map((n) => (node: n, score: _score(n, narrativeState.currentScene)))
        .toList()
      ..sort((a, b) => b.score.compareTo(a.score));

    // Map top-scored cluster nodes to card IDs.
    final topNodes = scored.take(poolSize).map((e) => e.node).toList();
    final cardIds = <int>[];
    for (final node in topNodes) {
      if (node.conceptType == KgNodeType.cluster || node.conceptType == KgNodeType.word) {
        final clusterId = int.tryParse(node.conceptKey.split('.').last);
        if (clusterId != null) {
          final clusterCards = await _cards.getCardsByCluster(clusterId);
          cardIds.addAll(clusterCards.map((c) => c.id));
        }
      }
    }

    return cardIds.take(poolSize).toList();
  }

  /// Returns frontier nodes: prerequisites met, own proficiency below mastery.
  List<KgNode> _findFrontierNodes(
    List<KgNode> goalNodes,
    List<KgNode> allNodes,
    List<KgEdge> prereqEdges,
  ) {
    final nodeMap = {for (final n in allNodes) n.id: n};

    // Build reverse-prerequisite adjacency: targetId -> [sourceIds]
    final reversePrereq = <int, List<int>>{};
    for (final e in prereqEdges) {
      reversePrereq.putIfAbsent(e.targetId, () => []).add(e.sourceId);
    }

    final frontier = <KgNode>[];
    final visited = <int>{};
    final queue = List<KgNode>.from(goalNodes);

    while (queue.isNotEmpty) {
      final current = queue.removeAt(0);
      if (visited.contains(current.id)) continue;
      visited.add(current.id);

      // Check if this node is in the frontier.
      final prereqIds = reversePrereq[current.id] ?? [];
      final prereqsMet = prereqIds.every((pid) {
        final prereq = nodeMap[pid];
        return prereq == null || prereq.proficiency >= _prerequisiteThreshold;
      });

      if (prereqsMet && current.proficiency < _masteryThreshold) {
        frontier.add(current);
      }

      // Walk backwards.
      for (final prereqId in prereqIds) {
        final prereqNode = nodeMap[prereqId];
        if (prereqNode != null && !visited.contains(prereqId)) {
          queue.add(prereqNode);
        }
      }
    }

    return frontier;
  }

  double _score(KgNode node, int currentScene) {
    // Base score: how much the node still needs practice.
    final needScore = 1.0 - node.proficiency;

    // Recency penalty: nodes practiced very recently get a slight penalty.
    final daysSinceLastPractice = node.lastPracticed == null
        ? 30
        : DateTime.now().difference(node.lastPracticed!).inDays;
    final recencyPenalty = daysSinceLastPractice < 1 ? 0.5 : 1.0;

    // Narrative relevance: slight boost (placeholder — could be richer).
    const narrativeRelevance = 1.0;

    return needScore * recencyPenalty * narrativeRelevance;
  }
}
