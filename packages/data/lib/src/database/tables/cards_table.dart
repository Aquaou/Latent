import 'package:drift/drift.dart';

class VocabularyClustersTable extends Table {
  @override
  String get tableName => 'vocabulary_clusters';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get nameKey => text()();     // L10n key, e.g. "cluster.cafe"
  TextColumn get theme => text()();
  TextColumn get imageAsset => text().nullable()();
  IntColumn get displayOrder => integer().withDefault(const Constant(0))();
}

class CardsTable extends Table {
  @override
  String get tableName => 'cards';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get targetLang => text()();
  TextColumn get nativeLang => text()();
  TextColumn get audioPath => text().nullable()();
  IntColumn get clusterId =>
      integer().nullable().references(VocabularyClustersTable, #id)();
  TextColumn get cardType => text().withDefault(const Constant('sentence'))();
  // ENUM: sentence | word | dialogue_turn
  IntColumn get narrativeSceneId => integer().nullable()();
  IntColumn get createdAt => integer()(); // Unix timestamp ms
  TextColumn get metadataJson => text().nullable()();
}
