import '../repositories/i_kg_repository.dart';

/// Updates KG node proficiency after a review or conversation session.
///
/// Uses Exponential Moving Average:
///   new_proficiency = 0.8 * old + 0.2 * normalized_rating
///
/// Then propagates through `reinforces` edges with a damping factor of 0.3.
class UpdateKgProficiencyUseCase {
  UpdateKgProficiencyUseCase({required IKgRepository kgRepository})
      : _kg = kgRepository;

  final IKgRepository _kg;

  static const double _emaAlpha = 0.2;
  static const double _reinforceDamping = 0.3;

  /// Updates proficiency for [nodeConceptKey] given a normalized rating (0–1).
  Future<void> execute({
    required String nodeConceptKey,
    required double normalizedRating,
  }) async {
    final now = DateTime.now();
    final node = await _kg.getNodeByKey(nodeConceptKey);
    if (node == null) return;

    final newProficiency =
        ((1 - _emaAlpha) * node.proficiency + _emaAlpha * normalizedRating)
            .clamp(0.0, 1.0);

    await _kg.saveNodeProficiency(node.id, newProficiency, now);

    // Propagate through reinforces edges.
    final dependents = await _kg.getDependentNodes(node.id);
    for (final dependent in dependents) {
      final reinforcedGain = normalizedRating * _reinforceDamping;
      final reinforcedProficiency =
          ((1 - _emaAlpha * _reinforceDamping) * dependent.proficiency +
                  _emaAlpha * reinforcedGain)
              .clamp(0.0, 1.0);
      await _kg.saveNodeProficiency(dependent.id, reinforcedProficiency, now);
    }
  }
}
