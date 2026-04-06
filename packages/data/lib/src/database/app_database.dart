import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/cards_table.dart';
import 'tables/srs_tables.dart';
import 'tables/kg_tables.dart';
import 'tables/narrative_tables.dart';
import 'tables/user_tables.dart';
import 'tables/content_tables.dart';
import 'daos/cards_dao.dart';
import 'daos/srs_dao.dart';
import 'daos/kg_dao.dart';
import 'daos/narrative_dao.dart';
import 'daos/user_dao.dart';
import 'daos/content_dao.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    CardsTable,
    VocabularyClustersTable,
    SrsCardStateTable,
    SrsReviewLogTable,
    FsrsGlobalParamsTable,
    KgNodesTable,
    KgEdgesTable,
    NarrativeStateTable,
    NarrativeScenesTable,
    UserProfileTable,
    StreakStateTable,
    HabitRewardsLogTable,
    NarrowListeningTracksTable,
    ListeningProgressTable,
  ],
  daos: [
    CardsDao,
    SrsDao,
    KgDao,
    NarrativeDao,
    UserDao,
    ContentDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        onUpgrade: (m, from, to) async {
          // Schema migrations will be added here as the version increments.
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
          await customStatement('PRAGMA journal_mode = WAL');
        },
      );

  /// Factory constructor that creates the database at the platform-appropriate path.
  static AppDatabase create(String supportDir) {
    final dbPath = p.join(supportDir, 'lang_app.db');
    return AppDatabase(driftDatabase(name: 'lang_app', native: DriftNativeOptions(databasePath: () async => dbPath)));
  }
}
