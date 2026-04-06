import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  const UserProfile({
    required this.nativeLang,
    required this.targetLang,
    required this.proficiencyBand,
    required this.totalXp,
    required this.dailyNewCardCap,
    required this.createdAt,
  });

  final String nativeLang;
  final String targetLang;

  /// CEFR band: A1, A2, B1, B2, C1, C2.
  final String proficiencyBand;
  final int totalXp;
  final int dailyNewCardCap;
  final DateTime createdAt;

  @override
  List<Object?> get props => [nativeLang, targetLang, proficiencyBand, totalXp];
}
