import '../entities/kg_node.dart';

/// Controls the level of corrective feedback given to the learner.
///
/// Level 1 — immediate explicit correction: [FEEDBACK]...[/FEEDBACK]
/// Level 2 — correction at end of exchange
/// Level 3 — implicit recast (restates correct form, no label)
/// Level 4 — minimal recast
/// Level 5 — no correction; natural conversation only
class TeacherFadingController {
  const TeacherFadingController();

  static const int maxLevel = 5;
  static const int minLevel = 1;

  /// Computes the fading level for a session targeting [targetNodes].
  ///
  /// The session fading level is the MINIMUM across all target nodes —
  /// the weakest skill determines how much scaffolding is provided.
  int sessionFadingLevel(List<KgNode> targetNodes) {
    if (targetNodes.isEmpty) return minLevel;
    final minProficiency =
        targetNodes.map((n) => n.proficiency).reduce((a, b) => a < b ? a : b);
    return _proficiencyToLevel(minProficiency);
  }

  /// Returns the fading level for a single KG node's proficiency.
  int _proficiencyToLevel(double proficiency) {
    if (proficiency < 0.4) return 1;
    if (proficiency < 0.55) return 2;
    if (proficiency < 0.70) return 3;
    if (proficiency < 0.90) return 4;
    return 5;
  }

  /// Builds the teacher instruction string to inject into the LLM system prompt.
  String buildSystemPromptInstruction(int level) => switch (level) {
        1 => 'Correct grammar and pronunciation errors immediately. '
            'Wrap corrections in [FEEDBACK]...[/FEEDBACK] tags.',
        2 => 'Let the conversation flow naturally. At the end of each exchange, '
            'gently summarize any errors using [FEEDBACK]...[/FEEDBACK] tags.',
        3 => 'Do not explicitly label corrections. If the learner makes an error, '
            'incorporate the correct form naturally in your reply (implicit recast). '
            'Do not use [FEEDBACK] tags.',
        4 => 'Have a natural conversation. Only recast the most critical errors. '
            'No correction labels.',
        5 => 'Engage in a fully natural conversation. '
            'Do not correct errors; model correct usage organically.',
        _ => '',
      };
}
