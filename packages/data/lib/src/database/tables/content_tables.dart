import 'package:drift/drift.dart';

import 'cards_table.dart';

class NarrowListeningTracksTable extends Table {
  @override
  String get tableName => 'narrow_listening_tracks';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get clusterId =>
      integer().nullable().references(VocabularyClustersTable, #id)();
  TextColumn get title => text()();
  TextColumn get speakerAccent => text().nullable()();
  IntColumn get durationMs => integer().nullable()();
  TextColumn get filePath => text()();
  TextColumn get transcriptJson =>
      text().nullable()(); // timestamped word-level transcript
  BoolColumn get downloaded =>
      boolean().withDefault(const Constant(false))();
}

class ListeningProgressTable extends Table {
  @override
  String get tableName => 'listening_progress';

  IntColumn get trackId =>
      integer().references(NarrowListeningTracksTable, #id)();
  IntColumn get listenCount =>
      integer().withDefault(const Constant(0))();
  IntColumn get lastPositionMs =>
      integer().withDefault(const Constant(0))();
  BoolColumn get completed =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {trackId};
}
