import 'package:equatable/equatable.dart';

class VocabularyCluster extends Equatable {
  const VocabularyCluster({
    required this.id,
    required this.nameKey,
    required this.theme,
    this.imageAsset,
    required this.displayOrder,
  });

  final int id;

  /// L10n key (e.g., "cluster.cafe", "cluster.airport").
  final String nameKey;
  final String theme;
  final String? imageAsset;
  final int displayOrder;

  @override
  List<Object?> get props => [id, nameKey];
}
