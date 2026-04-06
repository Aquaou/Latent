import '../entities/conversation_turn.dart';

/// Manages the conversation history for the LLM context window.
///
/// Phi-3 Mini has a 4096-token context. This manager keeps the history
/// within a safe budget by dropping the oldest turns when needed.
/// Key facts from dropped turns are summarized into a compressed string.
class ConversationContextManager {
  ConversationContextManager({
    this.maxTokenBudget = 2800,
    this.systemPromptTokenEstimate = 400,
  });

  final int maxTokenBudget;
  final int systemPromptTokenEstimate;

  final List<ConversationTurn> _turns = [];

  /// Errors made, accumulated from dropped turns.
  final List<String> _memoryErrors = [];

  /// Vocabulary used, accumulated from dropped turns.
  final Set<String> _memoryVocab = {};

  List<ConversationTurn> get turns => List.unmodifiable(_turns);

  /// Adds a turn and prunes oldest turns if the token budget is exceeded.
  void addTurn(ConversationTurn turn) {
    _turns.add(turn);
    _pruneIfNeeded();
  }

  /// Clears all turns (at the start of a new conversation session).
  void reset() {
    _turns.clear();
    _memoryErrors.clear();
    _memoryVocab.clear();
  }

  /// Builds the full history string to inject into the LLM prompt.
  String buildHistoryText() {
    final buffer = StringBuffer();

    if (_memoryErrors.isNotEmpty || _memoryVocab.isNotEmpty) {
      buffer.writeln('[Previous context]');
      if (_memoryVocab.isNotEmpty) {
        buffer.writeln('Vocabulary used: ${_memoryVocab.take(20).join(', ')}');
      }
      if (_memoryErrors.isNotEmpty) {
        buffer.writeln('Errors to watch: ${_memoryErrors.take(5).join('; ')}');
      }
      buffer.writeln();
    }

    for (final turn in _turns) {
      final prefix = turn.speaker == ConversationSpeaker.user ? 'User' : 'Assistant';
      buffer.writeln('$prefix: ${turn.text}');
    }

    return buffer.toString();
  }

  // ---------------------------------------------------------------------------

  void _pruneIfNeeded() {
    while (_estimateTotalTokens() > maxTokenBudget && _turns.length > 2) {
      final dropped = _turns.removeAt(0);
      // Accumulate memory from dropped turn.
      if (dropped.feedbackTags != null) {
        _memoryErrors.addAll(dropped.feedbackTags!);
        if (_memoryErrors.length > 20) {
          _memoryErrors.removeRange(0, _memoryErrors.length - 20);
        }
      }
      // Very rough vocab extraction: words > 4 chars from assistant turns.
      if (dropped.speaker == ConversationSpeaker.assistant) {
        for (final word in dropped.text.split(RegExp(r'\W+'))) {
          if (word.length > 4) _memoryVocab.add(word.toLowerCase());
        }
      }
    }
  }

  /// Rough token estimate: ~4 characters per token (whitespace tokenizer).
  int _estimateTotalTokens() {
    final historyChars = _turns.fold<int>(
      0,
      (sum, t) => sum + t.text.length + 10, // +10 for speaker prefix
    );
    return systemPromptTokenEstimate + historyChars ~/ 4;
  }
}
