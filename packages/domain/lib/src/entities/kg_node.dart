import 'package:equatable/equatable.dart';

enum KgNodeType { phoneme, word, grammarRule, cluster, skill }

class KgNode extends Equatable {
  const KgNode({
    required this.id,
    required this.conceptType,
    required this.conceptKey,
    required this.label,
    required this.proficiency,
    this.lastPracticed,
  });

  final int id;
  final KgNodeType conceptType;

  /// Stable key used in scene JSON and ARB files (e.g., "phoneme.r", "cluster.cafe").
  final String conceptKey;
  final String label;

  /// 0.0 = never seen, 1.0 = mastered.
  final double proficiency;
  final DateTime? lastPracticed;

  KgNode copyWith({double? proficiency, DateTime? lastPracticed}) => KgNode(
        id: id,
        conceptType: conceptType,
        conceptKey: conceptKey,
        label: label,
        proficiency: proficiency ?? this.proficiency,
        lastPracticed: lastPracticed ?? this.lastPracticed,
      );

  @override
  List<Object?> get props => [id, conceptKey];
}
