import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/conversation_notifier.dart';

class ConversationScreen extends ConsumerStatefulWidget {
  const ConversationScreen({super.key});

  @override
  ConsumerState<ConversationScreen> createState() => _ConversationScreenState();
}

class _ConversationScreenState extends ConsumerState<ConversationScreen> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    _controller.clear();
    ref.read(conversationNotifierProvider.notifier).sendMessage(text);
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(conversationNotifierProvider);
    final theme = Theme.of(context);

    // Auto-scroll when new tokens arrive.
    ref.listen(conversationNotifierProvider, (_, __) => _scrollToBottom());

    return Scaffold(
      appBar: AppBar(title: const Text('Conversation Practice')),
      body: Column(
        children: [
          Expanded(
            child: state.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(
                child: Padding(
                  padding: const EdgeInsetsDirectional.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.offline_bolt_outlined, size: 48),
                      const SizedBox(height: 16),
                      Text('$e', textAlign: TextAlign.center),
                    ],
                  ),
                ),
              ),
              data: (data) => ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsetsDirectional.all(16),
                itemCount: data.turns.length + (data.isGenerating ? 1 : 0),
                itemBuilder: (context, i) {
                  if (data.isGenerating && i == data.turns.length) {
                    return _BubbleWidget(
                      text: data.streamingText,
                      isUser: false,
                      isStreaming: true,
                    );
                  }
                  final turn = data.turns[i];
                  return _BubbleWidget(
                    text: turn.text,
                    isUser: turn.speaker.name == 'user',
                    isStreaming: false,
                  );
                },
              ),
            ),
          ),
          _InputBar(
            controller: _controller,
            onSend: _send,
            isGenerating: state.valueOrNull?.isGenerating ?? false,
          ),
        ],
      ),
    );
  }
}

class _BubbleWidget extends StatelessWidget {
  const _BubbleWidget({
    required this.text,
    required this.isUser,
    required this.isStreaming,
  });

  final String text;
  final bool isUser;
  final bool isStreaming;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLtr = Directionality.of(context) == TextDirection.ltr;

    return Align(
      alignment: isUser
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsetsDirectional.symmetric(
            horizontal: 16, vertical: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isUser
              ? theme.colorScheme.primaryContainer
              : theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                text,
                style: theme.textTheme.bodyMedium,
              ),
            ),
            if (isStreaming) ...[
              const SizedBox(width: 8),
              SizedBox.square(
                dimension: 12,
                child: CircularProgressIndicator(
                  strokeWidth: 1.5,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  const _InputBar({
    required this.controller,
    required this.onSend,
    required this.isGenerating,
  });

  final TextEditingController controller;
  final VoidCallback onSend;
  final bool isGenerating;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 8),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                enabled: !isGenerating,
                decoration: const InputDecoration(
                  hintText: 'Speak or type…',
                  border: OutlineInputBorder(),
                  contentPadding:
                      EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 12),
                ),
                onSubmitted: (_) => onSend(),
                textInputAction: TextInputAction.send,
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filled(
              icon: const Icon(Icons.send),
              onPressed: isGenerating ? null : onSend,
            ),
          ],
        ),
      ),
    );
  }
}
