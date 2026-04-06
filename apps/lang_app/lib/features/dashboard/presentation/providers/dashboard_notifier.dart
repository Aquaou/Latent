import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/di/providers.dart';

part 'dashboard_notifier.g.dart';

class DashboardData {
  const DashboardData({
    required this.currentStreak,
    required this.longestStreak,
    required this.totalXp,
    required this.dueCardCount,
  });

  final int currentStreak;
  final int longestStreak;
  final int totalXp;
  final int dueCardCount;
}

@riverpod
Future<DashboardData> dashboardNotifier(Ref ref) async {
  final userRepo = await ref.watch(userRepositoryProvider.future);
  final getDueCards = await ref.watch(getDueCardsUseCaseProvider.future);

  final profile = await userRepo.getUserProfile();
  final streak = await userRepo.getStreakState();
  final dueCards = await getDueCards.execute(DateTime.now());

  return DashboardData(
    currentStreak: streak.currentStreak,
    longestStreak: streak.longestStreak,
    totalXp: profile.totalXp,
    dueCardCount: dueCards.length,
  );
}
