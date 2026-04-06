import 'dart:convert';

import 'package:domain/domain.dart';
import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../database/tables/narrative_tables.dart';

class NarrativeRepository implements INarrativeRepository {
  NarrativeRepository(this._db);

  final AppDatabase _db;

  @override
  Future<NarrativeState> getNarrativeState() async {
    final row = await _db.narrativeDao.getNarrativeState();
    if (row == null) {
      final defaultState = const NarrativeState(
        currentChapter: 1,
        currentScene: 1,
        sceneFlags: {},
        npcRelationships: {},
      );
      await saveNarrativeState(defaultState);
      return defaultState;
    }
    return NarrativeState(
      currentChapter: row.currentChapter,
      currentScene: row.currentScene,
      sceneFlags: Map<String, bool>.from(
          jsonDecode(row.sceneFlagsJson) as Map),
      npcRelationships: Map<String, double>.from(
          (jsonDecode(row.npcRelationshipJson) as Map)
              .map((k, v) => MapEntry(k as String, (v as num).toDouble()))),
    );
  }

  @override
  Future<void> saveNarrativeState(NarrativeState state) async {
    await _db.narrativeDao.upsertNarrativeState(
        NarrativeStateTableCompanion(
      id: const Value(1),
      currentChapter: Value(state.currentChapter),
      currentScene: Value(state.currentScene),
      sceneFlagsJson: Value(jsonEncode(state.sceneFlags)),
      npcRelationshipJson: Value(jsonEncode(state.npcRelationships)),
    ));
  }

  @override
  Future<NarrativeScene?> getScene(int chapter, int scene) async {
    final row = await _db.narrativeDao.getScene(chapter, scene);
    return row == null ? null : _mapScene(row);
  }

  @override
  Future<List<NarrativeScene>> getScenesForChapter(int chapter) async {
    final rows = await _db.narrativeDao.getScenesForChapter(chapter);
    return rows.map(_mapScene).toList();
  }

  NarrativeScene _mapScene(NarrativeScenesTableData row) => NarrativeScene(
        id: row.id,
        chapter: row.chapter,
        sceneNumber: row.sceneNumber,
        requiredCardIds:
            List<int>.from(jsonDecode(row.requiredCardsJson) as List),
        requiredSkillKeys:
            List<String>.from(jsonDecode(row.requiredSkillsJson) as List),
        dialogueAsset: row.dialogueAsset,
      );
}
