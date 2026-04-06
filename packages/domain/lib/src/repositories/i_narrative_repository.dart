import '../entities/narrative_scene.dart';

abstract interface class INarrativeRepository {
  Future<NarrativeState> getNarrativeState();
  Future<void> saveNarrativeState(NarrativeState state);
  Future<NarrativeScene?> getScene(int chapter, int scene);
  Future<List<NarrativeScene>> getScenesForChapter(int chapter);
}
