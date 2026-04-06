import '../entities/card.dart';
import '../entities/vocabulary_cluster.dart';

abstract interface class ICardRepository {
  Future<LangCard?> getCard(int id);
  Future<List<LangCard>> getCards(List<int> ids);
  Future<List<LangCard>> getCardsByCluster(int clusterId);
  Future<List<LangCard>> getNewCards({int limit = 20});
  Future<List<VocabularyCluster>> getClusters();
  Future<VocabularyCluster?> getCluster(int id);
}
