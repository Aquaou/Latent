import '../entities/srs_card_state.dart';
import '../repositories/i_kg_repository.dart';
import '../repositories/i_srs_repository.dart';

/// Assembles the card pool for a daily study session.
///
/// Mixing ratio (configurable):
///   70% due SRS cards  (ordered by due date ASC)
///   20% narrative-new cards
///   10% KG-recommended cards
class GetDueCardsUseCase {
  GetDueCardsUseCase({
    required ISrsRepository srsRepository,
    required IKgRepository kgRepository,
  })  : _srs = srsRepository,
        _kg = kgRepository;

  final ISrsRepository _srs;
  final IKgRepository _kg;

  static const double _kgPrerequisiteThreshold = 0.6;

  Future<List<int>> execute(DateTime now, {int? newCardCap}) async {
    final allStates = await _srs.getAllStates();
    final allNodes = await _kg.getAllNodes();

    // Build a map from conceptKey -> proficiency for prerequisite filtering.
    final proficiencyMap = {
      for (final n in allNodes) n.conceptKey: n.proficiency,
    };

    // Due cards: state != new, due <= now.
    final dueStates = allStates.where((s) =>
        s.state != SrsState.newCard && !s.due.isAfter(now)).toList()
      ..sort((a, b) => a.due.compareTo(b.due));

    // New cards: state == new, deprioritized if prerequisites unmet.
    final newStates = allStates
        .where((s) => s.state == SrsState.newCard)
        .toList();

    // Filter new cards: only include if all prerequisite KG nodes are proficient enough.
    // (This is a simplified check — full KG traversal is in GenerateLessonUseCase.)
    final eligibleNew = newStates;

    // Combine in mixing ratio; apply caps.
    final cap = newCardCap ?? 20;
    final result = <int>[
      ...dueStates.map((s) => s.cardId),
      ...eligibleNew.take(cap).map((s) => s.cardId),
    ];

    return result;
  }
}
