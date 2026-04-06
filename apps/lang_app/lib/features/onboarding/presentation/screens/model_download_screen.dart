import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/model_download_notifier.dart';

class ModelDownloadScreen extends ConsumerWidget {
  const ModelDownloadScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(modelDownloadNotifierProvider);
    final notifier = ref.read(modelDownloadNotifierProvider.notifier);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Download Models')),
      body: Padding(
        padding: const EdgeInsetsDirectional.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'These models enable offline conversation and pronunciation feedback. '
              'A one-time internet connection is required.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 32),
            _ModelTile(
              title: 'Conversation model (LLM)',
              subtitle: state.llmSize,
              progress: state.llmProgress,
              status: state.llmStatus,
            ),
            const SizedBox(height: 16),
            _ModelTile(
              title: 'Speech recognition (Whisper)',
              subtitle: state.asrSize,
              progress: state.asrProgress,
              status: state.asrStatus,
            ),
            if (state.error != null) ...[
              const SizedBox(height: 16),
              Text(
                state.error!,
                style: TextStyle(color: theme.colorScheme.error),
              ),
            ],
            const Spacer(),
            if (state.isIdle)
              FilledButton(
                onPressed: notifier.startDownload,
                child: const Text('Download'),
              ),
            if (state.isDownloading)
              FilledButton(
                onPressed: null,
                child: const Text('Downloading…'),
              ),
            if (state.isComplete)
              FilledButton(
                onPressed: () => context.go('/dashboard'),
                child: const Text('Continue'),
              ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => context.go('/dashboard'),
              child: const Text('Skip for now'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModelTile extends StatelessWidget {
  const _ModelTile({
    required this.title,
    required this.subtitle,
    required this.progress,
    required this.status,
  });

  final String title;
  final String subtitle;
  final double? progress; // null = not started
  final ModelDownloadStatus status;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: Theme.of(context).textTheme.titleSmall),
                      Text(subtitle,
                          style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                _StatusIcon(status: status),
              ],
            ),
            if (progress != null) ...[
              const SizedBox(height: 8),
              LinearProgressIndicator(value: progress),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatusIcon extends StatelessWidget {
  const _StatusIcon({required this.status});
  final ModelDownloadStatus status;

  @override
  Widget build(BuildContext context) {
    return switch (status) {
      ModelDownloadStatus.idle => const Icon(Icons.download_outlined),
      ModelDownloadStatus.downloading =>
        const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2)),
      ModelDownloadStatus.verifying => const Icon(Icons.verified_outlined),
      ModelDownloadStatus.complete =>
        Icon(Icons.check_circle, color: Theme.of(context).colorScheme.primary),
      ModelDownloadStatus.error =>
        Icon(Icons.error_outline, color: Theme.of(context).colorScheme.error),
    };
  }
}
