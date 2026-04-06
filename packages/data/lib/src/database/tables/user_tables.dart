import 'package:drift/drift.dart';

class UserProfileTable extends Table {
  @override
  String get tableName => 'user_profile';

  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get nativeLang => text().withDefault(const Constant('en'))();
  TextColumn get targetLang => text().withDefault(const Constant('es'))();
  TextColumn get proficiencyBand =>
      text().withDefault(const Constant('A1'))();
  IntColumn get totalXp => integer().withDefault(const Constant(0))();
  IntColumn get dailyNewCardCap =>
      integer().withDefault(const Constant(20))();
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class StreakStateTable extends Table {
  @override
  String get tableName => 'streak_state';

  IntColumn get id => integer().withDefault(const Constant(1))();
  IntColumn get currentStreak =>
      integer().withDefault(const Constant(0))();
  IntColumn get longestStreak =>
      integer().withDefault(const Constant(0))();
  TextColumn get lastActiveDate =>
      text().withDefault(const Constant('2000-01-01'))();
  IntColumn get freezeCount =>
      integer().withDefault(const Constant(0))();
  IntColumn get totalDaysPracticed =>
      integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

class HabitRewardsLogTable extends Table {
  @override
  String get tableName => 'habit_rewards_log';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get awardedAt => integer()(); // Unix timestamp ms
  TextColumn get rewardType => text()(); // xp|freeze|badge
  IntColumn get amount => integer().nullable()();
  TextColumn get trigger => text().nullable()(); // e.g. "streak_7"
}
