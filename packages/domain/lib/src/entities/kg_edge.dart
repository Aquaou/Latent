import 'package:equatable/equatable.dart';

enum KgEdgeType { prerequisite, coOccurs, reinforces, blocks }

class KgEdge extends Equatable {
  const KgEdge({
    required this.id,
    required this.sourceId,
    required this.targetId,
    required this.edgeType,
    required this.weight,
  });

  final int id;
  final int sourceId;
  final int targetId;
  final KgEdgeType edgeType;

  /// Strength of the relationship (0–1).
  final double weight;

  @override
  List<Object?> get props => [id, sourceId, targetId, edgeType];
}
