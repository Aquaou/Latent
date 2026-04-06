import '../entities/streak_state.dart';
import '../repositories/i_user_repository.dart';

/// Updates the streak state after a completed daily session.
///
/// Rules:
///   - Completing a session on a new calendar day increments the streak.
///   - Missing a day resets the streak to 1 UNLESS a freeze is available.
///   - A freeze prevents streak reset once, then is consumed.
class UpdateStreakUseCase {
  UpdateStreakUseCase({required IUserRepository userRepository})
      : _user = userRepository;

  final IUserRepository _user;

  Future<StreakState> execute(DateTime now) async {
    final current = await _user.getStreakState();
    final today = _isoDate(now);
    final lastDate = current.lastActiveDate;

    if (lastDate == today) {
      // Already practiced today — no change.
      return current;
    }

    final daysDiff = _daysBetween(lastDate, today);

    final StreakState next;
    if (daysDiff == 1) {
      // Consecutive day.
      final newStreak = current.currentStreak + 1;
      next = StreakState(
        currentStreak: newStreak,
        longestStreak: newStreak > current.longestStreak
            ? newStreak
            : current.longestStreak,
        lastActiveDate: today,
        freezeCount: current.freezeCount,
        totalDaysPracticed: current.totalDaysPracticed + 1,
      );
    } else if (daysDiff > 1 && current.freezeCount > 0) {
      // Missed a day but freeze available — consume freeze.
      next = StreakState(
        currentStreak: current.currentStreak, // streak preserved
        longestStreak: current.longestStreak,
        lastActiveDate: today,
        freezeCount: current.freezeCount - 1,
        totalDaysPracticed: current.totalDaysPracticed + 1,
      );
    } else {
      // Streak broken.
      next = StreakState(
        currentStreak: 1,
        longestStreak: current.longestStreak,
        lastActiveDate: today,
        freezeCount: current.freezeCount,
        totalDaysPracticed: current.totalDaysPracticed + 1,
      );
    }

    await _user.saveStreakState(next);
    return next;
  }

  static String _isoDate(DateTime dt) =>
      '${dt.year.toString().padLeft(4, '0')}'
      '-${dt.month.toString().padLeft(2, '0')}'
      '-${dt.day.toString().padLeft(2, '0')}';

  static int _daysBetween(String fromIso, String toIso) {
    final from = DateTime.parse(fromIso);
    final to = DateTime.parse(toIso);
    return to.difference(from).inDays;
  }
}
