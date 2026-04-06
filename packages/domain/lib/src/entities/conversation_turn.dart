import 'package:equatable/equatable.dart';

enum ConversationSpeaker { user, assistant }

class ConversationTurn extends Equatable {
  const ConversationTurn({
    required this.speaker,
    required this.text,
    required this.timestamp,
    this.feedbackTags,
  });

  final ConversationSpeaker speaker;
  final String text;
  final DateTime timestamp;

  /// Corrective feedback extracted from [FEEDBACK]...[/FEEDBACK] tags.
  final List<String>? feedbackTags;

  @override
  List<Object?> get props => [speaker, text, timestamp];
}
