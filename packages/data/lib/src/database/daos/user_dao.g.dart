// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dao.dart';

// ignore_for_file: type=lint
mixin _$UserDaoMixin on DatabaseAccessor<AppDatabase> {
  $UserProfileTableTable get userProfileTable =>
      attachedDatabase.userProfileTable;
  $StreakStateTableTable get streakStateTable =>
      attachedDatabase.streakStateTable;
  $HabitRewardsLogTableTable get habitRewardsLogTable =>
      attachedDatabase.habitRewardsLogTable;
  UserDaoManager get managers => UserDaoManager(this);
}

class UserDaoManager {
  final _$UserDaoMixin _db;
  UserDaoManager(this._db);
  $$UserProfileTableTableTableManager get userProfileTable =>
      $$UserProfileTableTableTableManager(
          _db.attachedDatabase, _db.userProfileTable);
  $$StreakStateTableTableTableManager get streakStateTable =>
      $$StreakStateTableTableTableManager(
          _db.attachedDatabase, _db.streakStateTable);
  $$HabitRewardsLogTableTableTableManager get habitRewardsLogTable =>
      $$HabitRewardsLogTableTableTableManager(
          _db.attachedDatabase, _db.habitRewardsLogTable);
}
