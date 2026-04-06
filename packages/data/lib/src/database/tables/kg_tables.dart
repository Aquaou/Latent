import 'package:drift/drift.dart';

class KgNodesTable extends Table {
  @override
  String get tableName => 'kg_nodes';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get conceptType => text()(); // phoneme|word|grammar_rule|cluster|skill
  TextColumn get conceptKey => text().unique()(); // e.g. "phoneme.r"
  TextColumn get label => text()();
  RealColumn get proficiency =>
      real().withDefault(const Constant(0.0))();
  IntColumn get lastPracticed => integer().nullable()(); // Unix timestamp ms
}

class KgEdgesTable extends Table {
  @override
  String get tableName => 'kg_edges';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get sourceId => integer().references(KgNodesTable, #id)();
  IntColumn get targetId => integer().references(KgNodesTable, #id)();
  TextColumn get edgeType => text()(); // prerequisite|co_occurs|reinforces|blocks
  RealColumn get weight => real().withDefault(const Constant(1.0))();
}
