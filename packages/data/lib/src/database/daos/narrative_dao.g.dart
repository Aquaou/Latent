// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'narrative_dao.dart';

// ignore_for_file: type=lint
mixin _$NarrativeDaoMixin on DatabaseAccessor<AppDatabase> {
  $NarrativeStateTableTable get narrativeStateTable =>
      attachedDatabase.narrativeStateTable;
  $NarrativeScenesTableTable get narrativeScenesTable =>
      attachedDatabase.narrativeScenesTable;
  NarrativeDaoManager get managers => NarrativeDaoManager(this);
}

class NarrativeDaoManager {
  final _$NarrativeDaoMixin _db;
  NarrativeDaoManager(this._db);
  $$NarrativeStateTableTableTableManager get narrativeStateTable =>
      $$NarrativeStateTableTableTableManager(
          _db.attachedDatabase, _db.narrativeStateTable);
  $$NarrativeScenesTableTableTableManager get narrativeScenesTable =>
      $$NarrativeScenesTableTableTableManager(
          _db.attachedDatabase, _db.narrativeScenesTable);
}
