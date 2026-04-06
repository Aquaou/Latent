import '../entities/conversation_turn.dart';
import '../entities/kg_node.dart';
import '../repositories/i_kg_repository.dart';
import '../repositories/i_narrative_repository.dart';
import '../services/conversation_context_manager.dart';
import '../services/i_llama_service.dart';
import '../services/teacher_fading_controller.dart';

/// Orchestrates the offline LLM conversation loop.
///
/// Responsibilities:
///   - Build the system prompt from narrative context + teacher fading level.
///   - Manage rolling conversation history via [ConversationContextManager].
///   - Stream LLM tokens back to the caller.
///   - Parse [FEEDBACK]...[/FEEDBACK] tags from responses.
///   - Update KG proficiency based on feedback tags.
class ConversationOrchestrator {
  ConversationOrchestrator({
    required ILlamaService llamaService,
    required IKgRepository kgRepository,
    required INarrativeRepository narrativeRepository,
    TeacherFadingController? fadingController,
    ConversationContextManager? contextManager,
  })  : _llama = llamaService,
        _kg = kgRepository,
        _narrative = narrativeRepository,
        _fading = fadingController ?? const TeacherFadingController(),
        _context = contextManager ?? ConversationContextManager();

  final ILlamaService _llama;
  final IKgRepository _kg;
  final INarrativeRepository _narrative;
  final TeacherFadingController _fading;
  final ConversationContextManager _context;

  String _targetLang = 'en';
  String _cefrBand = 'A1';
  String _sceneDescription = '';
  List<String> _clusterKeywords = [];
  int _fadingLevel = 1;

  /// Call once before starting a conversation session.
  Future<void> initSession({
    required String targetLang,
    required String cefrBand,
    required String sceneDescription,
    required List<String> clusterKeywords,
    required List<KgNode> targetNodes,
  }) async {
    _targetLang = targetLang;
    _cefrBand = cefrBand;
    _sceneDescription = sceneDescription;
    _clusterKeywords = clusterKeywords;
    _fadingLevel = _fading.sessionFadingLevel(targetNodes);
    _context.reset();
  }

  /// Sends [userMessage] to the LLM and streams the response tokens.
  ///
  /// The returned stream emits individual tokens as they are generated.
  /// The stream completes when generation finishes.
  Stream<String> sendMessage(String userMessage) async* {
    final userTurn = ConversationTurn(
      speaker: ConversationSpeaker.user,
      text: userMessage,
      timestamp: DateTime.now(),
    );
    _context.addTurn(userTurn);

    final prompt = _buildPrompt();

    final buffer = StringBuffer();
    await for (final token in _llama.generateTokens(prompt, maxTokens: 512)) {
      buffer.write(token);
      yield token;
    }

    final responseText = buffer.toString();
    final feedbackTags = _extractFeedbackTags(responseText);

    final assistantTurn = ConversationTurn(
      speaker: ConversationSpeaker.assistant,
      text: responseText,
      timestamp: DateTime.now(),
      feedbackTags: feedbackTags.isNotEmpty ? feedbackTags : null,
    );
    _context.addTurn(assistantTurn);
  }

  String _buildPrompt() {
    final fadingInstruction = _fading.buildSystemPromptInstruction(_fadingLevel);
    final history = _context.buildHistoryText();
    final keywords = _clusterKeywords.take(30).join(', ');

    return '''[SYSTEM]
You are a $_targetLang language tutor. The learner is at CEFR level $_cefrBand.
Current scene: $_sceneDescription
Active vocabulary: $keywords
$fadingInstruction
Keep responses conversational and concise (under 100 words unless explaining grammar).
[/SYSTEM]
$history''';
  }

  List<String> _extractFeedbackTags(String response) {
    final pattern = RegExp(r'\[FEEDBACK\](.*?)\[/FEEDBACK\]', dotAll: true);
    return pattern
        .allMatches(response)
        .map((m) => m.group(1)?.trim() ?? '')
        .where((s) => s.isNotEmpty)
        .toList();
  }
}
