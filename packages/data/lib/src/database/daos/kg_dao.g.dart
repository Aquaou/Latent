// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kg_dao.dart';

// ignore_for_file: type=lint
mixin _$KgDaoMixin on DatabaseAccessor<AppDatabase> {
  $KgNodesTableTable get kgNodesTable => attachedDatabase.kgNodesTable;
  $KgEdgesTableTable get kgEdgesTable => attachedDatabase.kgEdgesTable;
  KgDaoManager get managers => KgDaoManager(this);
}

class KgDaoManager {
  final _$KgDaoMixin _db;
  KgDaoManager(this._db);
  $$KgNodesTableTableTableManager get kgNodesTable =>
      $$KgNodesTableTableTableManager(_db.attachedDatabase, _db.kgNodesTable);
  $$KgEdgesTableTableTableManager get kgEdgesTable =>
      $$KgEdgesTableTableTableManager(_db.attachedDatabase, _db.kgEdgesTable);
}
