import 'package:domain/domain.dart';

import '../database/app_database.dart';
import '../database/tables/cards_table.dart';

class CardRepository implements ICardRepository {
  CardRepository(this._db);

  final AppDatabase _db;

  @override
  Future<LangCard?> getCard(int id) async {
    final row = await _db.cardsDao.getCard(id);
    return row == null ? null : _mapCard(row);
  }

  @override
  Future<List<LangCard>> getCards(List<int> ids) async {
    final rows = await _db.cardsDao.getCards(ids);
    return rows.map(_mapCard).toList();
  }

  @override
  Future<List<LangCard>> getCardsByCluster(int clusterId) async {
    final rows = await _db.cardsDao.getCardsByCluster(clusterId);
    return rows.map(_mapCard).toList();
  }

  @override
  Future<List<LangCard>> getNewCards({int limit = 20}) async {
    // Returns cards that don't yet have a SRS state row.
    // In practice, all cards have SRS rows — "new" means state == new.
    // This method returns the first [limit] cards by insert order.
    final clusters = await _db.cardsDao.getClusters();
    final allCards = <LangCard>[];
    for (final cluster in clusters) {
      final cards = await getCardsByCluster(cluster.id);
      allCards.addAll(cards);
      if (allCards.length >= limit) break;
    }
    return allCards.take(limit).toList();
  }

  @override
  Future<List<VocabularyCluster>> getClusters() async {
    final rows = await _db.cardsDao.getClusters();
    return rows.map(_mapCluster).toList();
  }

  @override
  Future<VocabularyCluster?> getCluster(int id) async {
    final clusters = await getClusters();
    try {
      return clusters.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  LangCard _mapCard(CardsTableData row) => LangCard(
        id: row.id,
        targetLang: row.targetLang,
        nativeLang: row.nativeLang,
        cardType: _parseCardType(row.cardType),
        audioPath: row.audioPath,
        clusterId: row.clusterId,
        narrativeSceneId: row.narrativeSceneId,
        createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
      );

  VocabularyCluster _mapCluster(VocabularyClustersTableData row) =>
      VocabularyCluster(
        id: row.id,
        nameKey: row.nameKey,
        theme: row.theme,
        imageAsset: row.imageAsset,
        displayOrder: row.displayOrder,
      );

  static CardType _parseCardType(String s) => switch (s) {
        'word' => CardType.word,
        'dialogue_turn' => CardType.dialogueTurn,
        _ => CardType.sentence,
      };
}
