import 'package:domain/domain.dart';
import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../database/tables/user_tables.dart';

class UserRepository implements IUserRepository {
  UserRepository(this._db);

  final AppDatabase _db;

  @override
  Future<UserProfile> getUserProfile() async {
    final row = await _db.userDao.getUserProfile();
    if (row == null) {
      final defaultProfile = UserProfile(
        nativeLang: 'en',
        targetLang: 'es',
        proficiencyBand: 'A1',
        totalXp: 0,
        dailyNewCardCap: 20,
        createdAt: DateTime.now(),
      );
      await saveUserProfile(defaultProfile);
      return defaultProfile;
    }
    return UserProfile(
      nativeLang: row.nativeLang,
      targetLang: row.targetLang,
      proficiencyBand: row.proficiencyBand,
      totalXp: row.totalXp,
      dailyNewCardCap: row.dailyNewCardCap,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
    );
  }

  @override
  Future<void> saveUserProfile(UserProfile profile) async {
    await _db.userDao.upsertUserProfile(UserProfileTableCompanion(
      id: const Value(1),
      nativeLang: Value(profile.nativeLang),
      targetLang: Value(profile.targetLang),
      proficiencyBand: Value(profile.proficiencyBand),
      totalXp: Value(profile.totalXp),
      dailyNewCardCap: Value(profile.dailyNewCardCap),
      createdAt: Value(profile.createdAt.millisecondsSinceEpoch),
    ));
  }

  @override
  Future<StreakState> getStreakState() async {
    final row = await _db.userDao.getStreakState();
    if (row == null) {
      final defaultStreak = StreakState(
        currentStreak: 0,
        longestStreak: 0,
        lastActiveDate: '2000-01-01',
        freezeCount: 0,
        totalDaysPracticed: 0,
      );
      await saveStreakState(defaultStreak);
      return defaultStreak;
    }
    return StreakState(
      currentStreak: row.currentStreak,
      longestStreak: row.longestStreak,
      lastActiveDate: row.lastActiveDate,
      freezeCount: row.freezeCount,
      totalDaysPracticed: row.totalDaysPracticed,
    );
  }

  @override
  Future<void> saveStreakState(StreakState state) async {
    await _db.userDao.upsertStreakState(StreakStateTableCompanion(
      id: const Value(1),
      currentStreak: Value(state.currentStreak),
      longestStreak: Value(state.longestStreak),
      lastActiveDate: Value(state.lastActiveDate),
      freezeCount: Value(state.freezeCount),
      totalDaysPracticed: Value(state.totalDaysPracticed),
    ));
  }

  @override
  Future<void> addXp(int amount) => _db.userDao.addXp(amount);
}
