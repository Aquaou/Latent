import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/cards_table.dart';

part 'cards_dao.g.dart';

@DriftAccessor(tables: [CardsTable, VocabularyClustersTable])
class CardsDao extends DatabaseAccessor<AppDatabase> with _$CardsDaoMixin {
  CardsDao(super.db);

  Future<CardsTableData?> getCard(int id) =>
      (select(cardsTable)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<CardsTableData>> getCards(List<int> ids) =>
      (select(cardsTable)..where((t) => t.id.isIn(ids))).get();

  Future<List<CardsTableData>> getCardsByCluster(int clusterId) =>
      (select(cardsTable)..where((t) => t.clusterId.equals(clusterId))).get();

  Future<List<VocabularyClustersTableData>> getClusters() =>
      (select(vocabularyClustersTable)
            ..orderBy([(t) => OrderingTerm.asc(t.displayOrder)]))
          .get();

  Future<int> insertCard(CardsTableCompanion card) =>
      into(cardsTable).insert(card);

  Future<int> insertCluster(VocabularyClustersTableCompanion cluster) =>
      into(vocabularyClustersTable).insert(cluster);
}
