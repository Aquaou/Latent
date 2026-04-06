import '../entities/srs_card_state.dart';
import '../entities/narrative_scene.dart';
import '../repositories/i_card_repository.dart';
import '../repositories/i_kg_repository.dart';
import '../repositories/i_narrative_repository.dart';
import '../repositories/i_srs_repository.dart';

/// Checks if the current narrative scene is complete and advances to the next,
/// adding new SRS cards and KG nodes for the newly unlocked scene.
class NarrativeUnlockUseCase {
  NarrativeUnlockUseCase({
    required INarrativeRepository narrativeRepository,
    required ISrsRepository srsRepository,
    required IKgRepository kgRepository,
    required ICardRepository cardRepository,
  })  : _narrative = narrativeRepository,
        _srs = srsRepository,
        _kg = kgRepository,
        _cards = cardRepository;

  final INarrativeRepository _narrative;
  final ISrsRepository _srs;
  final IKgRepository _kg;
  final ICardRepository _cards;

  static const double _skillUnlockThreshold = 0.6;

  /// Checks if the current scene is completable and advances if so.
  /// Returns [true] if a scene was unlocked.
  Future<bool> checkAndAdvance() async {
    final state = await _narrative.getNarrativeState();
    final scene = await _narrative.getScene(
        state.currentChapter, state.currentScene);
    if (scene == null) return false;

    final canAdvance = await _canAdvance(scene);
    if (!canAdvance) return false;

    await _advanceScene(state, scene);
    return true;
  }

  Future<bool> _canAdvance(NarrativeScene scene) async {
    // All required cards must be in 'review' state.
    for (final cardId in scene.requiredCardIds) {
      final srsState = await _srs.getCardState(cardId);
      if (srsState == null || srsState.state != SrsState.review) return false;
    }

    // All required skills must have proficiency >= threshold.
    for (final skillKey in scene.requiredSkillKeys) {
      final node = await _kg.getNodeByKey(skillKey);
      if (node == null || node.proficiency < _skillUnlockThreshold) return false;
    }

    return true;
  }

  Future<void> _advanceScene(NarrativeState state, NarrativeScene scene) async {
    // Determine next scene.
    final nextScene = await _narrative.getScene(
      state.currentChapter,
      state.currentScene + 1,
    );
    // If no next scene in this chapter, try next chapter.
    final (nextChapter, nextSceneNum) = nextScene != null
        ? (state.currentChapter, state.currentScene + 1)
        : (state.currentChapter + 1, 1);

    final newState = NarrativeState(
      currentChapter: nextChapter,
      currentScene: nextSceneNum,
      sceneFlags: Map.from(state.sceneFlags),
      npcRelationships: Map.from(state.npcRelationships),
    );
    await _narrative.saveNarrativeState(newState);

    // Load the newly unlocked scene and enqueue its cards.
    final newScene = await _narrative.getScene(nextChapter, nextSceneNum);
    if (newScene == null) return;

    for (final cardId in newScene.requiredCardIds) {
      final existing = await _srs.getCardState(cardId);
      if (existing == null) {
        await _srs.saveCardState(SrsCardState.initial(cardId));
      }
    }
  }
}
