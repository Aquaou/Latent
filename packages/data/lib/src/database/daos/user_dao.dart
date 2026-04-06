import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/user_tables.dart';

part 'user_dao.g.dart';

@DriftAccessor(tables: [UserProfileTable, StreakStateTable, HabitRewardsLogTable])
class UserDao extends DatabaseAccessor<AppDatabase> with _$UserDaoMixin {
  UserDao(super.db);

  Future<UserProfileTableData?> getUserProfile() =>
      (select(userProfileTable)..where((t) => t.id.equals(1))).getSingleOrNull();

  Future<void> upsertUserProfile(UserProfileTableCompanion profile) =>
      into(userProfileTable).insertOnConflictUpdate(profile);

  Future<void> addXp(int amount) => customStatement(
        'UPDATE user_profile_table SET total_xp = total_xp + ?1 WHERE id = 1',
        [amount],
      );

  Future<StreakStateTableData?> getStreakState() =>
      (select(streakStateTable)..where((t) => t.id.equals(1))).getSingleOrNull();

  Future<void> upsertStreakState(StreakStateTableCompanion state) =>
      into(streakStateTable).insertOnConflictUpdate(state);

  Future<int> insertReward(HabitRewardsLogTableCompanion reward) =>
      into(habitRewardsLogTable).insert(reward);
}
