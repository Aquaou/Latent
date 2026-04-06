// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_dao.dart';

// ignore_for_file: type=lint
mixin _$ContentDaoMixin on DatabaseAccessor<AppDatabase> {
  $VocabularyClustersTableTable get vocabularyClustersTable =>
      attachedDatabase.vocabularyClustersTable;
  $NarrowListeningTracksTableTable get narrowListeningTracksTable =>
      attachedDatabase.narrowListeningTracksTable;
  $ListeningProgressTableTable get listeningProgressTable =>
      attachedDatabase.listeningProgressTable;
  ContentDaoManager get managers => ContentDaoManager(this);
}

class ContentDaoManager {
  final _$ContentDaoMixin _db;
  ContentDaoManager(this._db);
  $$VocabularyClustersTableTableTableManager get vocabularyClustersTable =>
      $$VocabularyClustersTableTableTableManager(
          _db.attachedDatabase, _db.vocabularyClustersTable);
  $$NarrowListeningTracksTableTableTableManager
      get narrowListeningTracksTable =>
          $$NarrowListeningTracksTableTableTableManager(
              _db.attachedDatabase, _db.narrowListeningTracksTable);
  $$ListeningProgressTableTableTableManager get listeningProgressTable =>
      $$ListeningProgressTableTableTableManager(
          _db.attachedDatabase, _db.listeningProgressTable);
}
