import 'package:equatable/equatable.dart';

enum CardType { sentence, word, dialogueTurn }

class LangCard extends Equatable {
  const LangCard({
    required this.id,
    required this.targetLang,
    required this.nativeLang,
    required this.cardType,
    this.audioPath,
    this.clusterId,
    this.narrativeSceneId,
    required this.createdAt,
  });

  final int id;
  final String targetLang;
  final String nativeLang;
  final CardType cardType;
  final String? audioPath;
  final int? clusterId;
  final int? narrativeSceneId;
  final DateTime createdAt;

  @override
  List<Object?> get props => [id];
}
