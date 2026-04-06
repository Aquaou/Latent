import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/srs_review_notifier.dart';

class SrsReviewScreen extends ConsumerWidget {
  const SrsReviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(srsReviewNotifierProvider);
    final notifier = ref.read(srsReviewNotifierProvider.notifier);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Review'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
      ),
      body: state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (data) {
          if (data.isSessionComplete) {
            return _SessionCompleteView(
              reviewedCount: data.reviewedCount,
              onDone: () => context.go('/dashboard'),
            );
          }

          return Padding(
            padding: const EdgeInsetsDirectional.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Progress indicator
                LinearProgressIndicator(
                  value: data.progress,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 24),

                // Card display
                Expanded(
                  child: _CardView(
                    targetText: data.currentCard.targetLang,
                    nativeText: data.currentCard.nativeLang,
                    showAnswer: data.showAnswer,
                    onReveal: notifier.revealAnswer,
                  ),
                ),

                // Rating buttons (only shown after reveal)
                if (data.showAnswer)
                  _RatingButtons(onRate: notifier.rate),

                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _CardView extends StatelessWidget {
  const _CardView({
    required this.targetText,
    required this.nativeText,
    required this.showAnswer,
    required this.onReveal,
  });

  final String targetText;
  final String nativeText;
  final bool showAnswer;
  final VoidCallback onReveal;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsetsDirectional.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              targetText,
              style: theme.textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            if (!showAnswer)
              OutlinedButton(
                onPressed: onReveal,
                child: const Text('Show Answer'),
              )
            else
              Text(
                nativeText,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
          ],
        ),
      ),
    );
  }
}

class _RatingButtons extends StatelessWidget {
  const _RatingButtons({required this.onRate});
  final void Function(int rating) onRate;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _RatingButton(
            label: 'Again', color: Colors.red, onTap: () => onRate(1)),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _RatingButton(
            label: 'Hard', color: Colors.orange, onTap: () => onRate(2)),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _RatingButton(
            label: 'Good', color: Colors.green, onTap: () => onRate(3)),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _RatingButton(
            label: 'Easy', color: Colors.blue, onTap: () => onRate(4)),
        ),
      ],
    );
  }
}

class _RatingButton extends StatelessWidget {
  const _RatingButton({
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return FilledButton.tonal(
      onPressed: onTap,
      style: FilledButton.styleFrom(
        backgroundColor: color.withOpacity(0.15),
        foregroundColor: color,
      ),
      child: Text(label),
    );
  }
}

class _SessionCompleteView extends StatelessWidget {
  const _SessionCompleteView({
    required this.reviewedCount,
    required this.onDone,
  });

  final int reviewedCount;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle_outline, size: 80, color: Colors.green),
            const SizedBox(height: 24),
            Text(
              'Session Complete!',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text('Reviewed $reviewedCount cards'),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: onDone,
              child: const Text('Back to Dashboard'),
            ),
          ],
        ),
      ),
    );
  }
}
