import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/content_tables.dart';

part 'content_dao.g.dart';

@DriftAccessor(tables: [NarrowListeningTracksTable, ListeningProgressTable])
class ContentDao extends DatabaseAccessor<AppDatabase>
    with _$ContentDaoMixin {
  ContentDao(super.db);

  Future<List<NarrowListeningTracksTableData>> getTracksByCluster(
          int clusterId) =>
      (select(narrowListeningTracksTable)
            ..where((t) => t.clusterId.equals(clusterId)))
          .get();

  Future<List<NarrowListeningTracksTableData>> getDownloadedTracks() =>
      (select(narrowListeningTracksTable)
            ..where((t) => t.downloaded.equals(true)))
          .get();

  Future<void> markTrackDownloaded(int trackId, String filePath) =>
      (update(narrowListeningTracksTable)
            ..where((t) => t.id.equals(trackId)))
          .write(NarrowListeningTracksTableCompanion(
        downloaded: const Value(true),
        filePath: Value(filePath),
      ));

  Future<ListeningProgressTableData?> getProgress(int trackId) =>
      (select(listeningProgressTable)
            ..where((t) => t.trackId.equals(trackId)))
          .getSingleOrNull();

  Future<void> upsertProgress(ListeningProgressTableCompanion progress) =>
      into(listeningProgressTable).insertOnConflictUpdate(progress);
}
