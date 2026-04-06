import '../entities/user_profile.dart';
import '../entities/streak_state.dart';

abstract interface class IUserRepository {
  Future<UserProfile> getUserProfile();
  Future<void> saveUserProfile(UserProfile profile);
  Future<StreakState> getStreakState();
  Future<void> saveStreakState(StreakState state);
  Future<void> addXp(int amount);
}
