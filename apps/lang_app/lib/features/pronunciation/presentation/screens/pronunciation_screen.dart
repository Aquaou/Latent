import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/pronunciation_notifier.dart';

class PronunciationScreen extends ConsumerWidget {
  const PronunciationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(pronunciationNotifierProvider);
    final notifier = ref.read(pronunciationNotifierProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Pronunciation')),
      body: state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (data) => Padding(
          padding: const EdgeInsetsDirectional.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Target sentence display
              Card(
                child: Padding(
                  padding: const EdgeInsetsDirectional.all(16),
                  child: Text(
                    data.targetText,
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Phoneme feedback display
              if (data.feedback != null)
                _PhonemeFeedbackWidget(
                  feedback: data.feedback!,
                ),

              const Spacer(),

              // Record button
              Center(
                child: GestureDetector(
                  onTapDown: (_) => notifier.startRecording(),
                  onTapUp: (_) => notifier.stopRecording(),
                  onTapCancel: () => notifier.stopRecording(),
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: data.isRecording
                          ? Colors.red
                          : Theme.of(context).colorScheme.primary,
                    ),
                    child: Icon(
                      data.isRecording ? Icons.stop : Icons.mic,
                      color: Colors.white,
                      size: 36,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Hold to speak',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _PhonemeFeedbackWidget extends StatelessWidget {
  const _PhonemeFeedbackWidget({required this.feedback});

  final dynamic feedback; // PronunciationFeedback

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Score: ${(feedback.overallScore * 100).round()}%',
                style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            // Phoneme color chips
            Wrap(
              spacing: 4,
              children: [
                for (final a in feedback.phonemeAnnotations)
                  _PhonemeChip(annotation: a),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PhonemeChip extends StatelessWidget {
  const _PhonemeChip({required this.annotation});
  final dynamic annotation;

  @override
  Widget build(BuildContext context) {
    final color = switch (annotation.status.name) {
      'correct' => Colors.green,
      'substituted' => Colors.orange,
      'missing' => Colors.red,
      'extra' => Colors.grey,
      _ => Colors.grey,
    };
    return Chip(
      label: Text(annotation.phoneme),
      backgroundColor: color.withOpacity(0.2),
      side: BorderSide(color: color),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}
