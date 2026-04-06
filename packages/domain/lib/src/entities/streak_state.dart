import 'package:equatable/equatable.dart';

class StreakState extends Equatable {
  const StreakState({
    required this.currentStreak,
    required this.longestStreak,
    required this.lastActiveDate,
    required this.freezeCount,
    required this.totalDaysPracticed,
  });

  final int currentStreak;
  final int longestStreak;
  final String lastActiveDate; // ISO date: YYYY-MM-DD
  final int freezeCount;
  final int totalDaysPracticed;

  @override
  List<Object?> get props => [currentStreak, lastActiveDate];
}
