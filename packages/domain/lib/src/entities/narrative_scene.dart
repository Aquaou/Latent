import 'package:equatable/equatable.dart';

class NarrativeScene extends Equatable {
  const NarrativeScene({
    required this.id,
    required this.chapter,
    required this.sceneNumber,
    required this.requiredCardIds,
    required this.requiredSkillKeys,
    required this.dialogueAsset,
  });

  final int id;
  final int chapter;
  final int sceneNumber;
  final List<int> requiredCardIds;
  final List<String> requiredSkillKeys;
  final String dialogueAsset;

  @override
  List<Object?> get props => [id];
}

class NarrativeState extends Equatable {
  const NarrativeState({
    required this.currentChapter,
    required this.currentScene,
    required this.sceneFlags,
    required this.npcRelationships,
  });

  final int currentChapter;
  final int currentScene;

  /// Arbitrary boolean flags set by scene completion (e.g., "met_shopkeeper").
  final Map<String, bool> sceneFlags;

  /// Per-NPC affinity score (0–1).
  final Map<String, double> npcRelationships;

  @override
  List<Object?> get props => [currentChapter, currentScene];
}
