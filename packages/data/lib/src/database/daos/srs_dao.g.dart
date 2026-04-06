// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'srs_dao.dart';

// ignore_for_file: type=lint
mixin _$SrsDaoMixin on DatabaseAccessor<AppDatabase> {
  $VocabularyClustersTableTable get vocabularyClustersTable =>
      attachedDatabase.vocabularyClustersTable;
  $CardsTableTable get cardsTable => attachedDatabase.cardsTable;
  $SrsCardStateTableTable get srsCardStateTable =>
      attachedDatabase.srsCardStateTable;
  $SrsReviewLogTableTable get srsReviewLogTable =>
      attachedDatabase.srsReviewLogTable;
  $FsrsGlobalParamsTableTable get fsrsGlobalParamsTable =>
      attachedDatabase.fsrsGlobalParamsTable;
  SrsDaoManager get managers => SrsDaoManager(this);
}

class SrsDaoManager {
  final _$SrsDaoMixin _db;
  SrsDaoManager(this._db);
  $$VocabularyClustersTableTableTableManager get vocabularyClustersTable =>
      $$VocabularyClustersTableTableTableManager(
          _db.attachedDatabase, _db.vocabularyClustersTable);
  $$CardsTableTableTableManager get cardsTable =>
      $$CardsTableTableTableManager(_db.attachedDatabase, _db.cardsTable);
  $$SrsCardStateTableTableTableManager get srsCardStateTable =>
      $$SrsCardStateTableTableTableManager(
          _db.attachedDatabase, _db.srsCardStateTable);
  $$SrsReviewLogTableTableTableManager get srsReviewLogTable =>
      $$SrsReviewLogTableTableTableManager(
          _db.attachedDatabase, _db.srsReviewLogTable);
  $$FsrsGlobalParamsTableTableTableManager get fsrsGlobalParamsTable =>
      $$FsrsGlobalParamsTableTableTableManager(
          _db.attachedDatabase, _db.fsrsGlobalParamsTable);
}
