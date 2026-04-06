import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/di/providers.dart';

part 'conversation_notifier.g.dart';

class ConversationData {
  const ConversationData({
    required this.turns,
    required this.isGenerating,
    required this.streamingText,
  });

  final List<ConversationTurn> turns;
  final bool isGenerating;
  final String streamingText;
}

@riverpod
class ConversationNotifier extends _$ConversationNotifier {
  @override
  Future<ConversationData> build() async {
    // Initialize the conversation orchestrator with current session context.
    final orchestrator =
        await ref.watch(conversationOrchestratorProvider.future);
    // Session init happens here; kg/narrative context injected.
    return const ConversationData(
      turns: [],
      isGenerating: false,
      streamingText: '',
    );
  }

  Future<void> sendMessage(String text) async {
    final current = state.valueOrNull;
    if (current == null || current.isGenerating) return;

    final userTurn = ConversationTurn(
      speaker: ConversationSpeaker.user,
      text: text,
      timestamp: DateTime.now(),
    );

    state = AsyncData(ConversationData(
      turns: [...current.turns, userTurn],
      isGenerating: true,
      streamingText: '',
    ));

    try {
      final orchestrator =
          await ref.read(conversationOrchestratorProvider.future);
      final buffer = StringBuffer();

      await for (final token in orchestrator.sendMessage(text)) {
        buffer.write(token);
        state = AsyncData(ConversationData(
          turns: state.valueOrNull?.turns ?? [userTurn],
          isGenerating: true,
          streamingText: buffer.toString(),
        ));
      }

      final assistantTurn = ConversationTurn(
        speaker: ConversationSpeaker.assistant,
        text: buffer.toString(),
        timestamp: DateTime.now(),
      );

      state = AsyncData(ConversationData(
        turns: [...(state.valueOrNull?.turns ?? [userTurn]), assistantTurn],
        isGenerating: false,
        streamingText: '',
      ));
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}
