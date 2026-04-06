import 'package:drift/drift.dart';

class NarrativeStateTable extends Table {
  @override
  String get tableName => 'narrative_state';

  IntColumn get id => integer().withDefault(const Constant(1))();
  IntColumn get currentChapter =>
      integer().withDefault(const Constant(1))();
  IntColumn get currentScene =>
      integer().withDefault(const Constant(1))();
  TextColumn get sceneFlagsJson =>
      text().withDefault(const Constant('{}'))();
  TextColumn get npcRelationshipJson =>
      text().withDefault(const Constant('{}'))();

  @override
  Set<Column> get primaryKey => {id};
}

class NarrativeScenesTable extends Table {
  @override
  String get tableName => 'narrative_scenes';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get chapter => integer()();
  IntColumn get sceneNumber => integer()();
  TextColumn get requiredCardsJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get requiredSkillsJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get dialogueAsset => text()(); // path to bundled JSON scene file
}
