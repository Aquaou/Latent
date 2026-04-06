import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/dashboard_notifier.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dashboardNotifierProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Today'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (data) => Padding(
          padding: const EdgeInsetsDirectional.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Streak display
              Card(
                child: Padding(
                  padding: const EdgeInsetsDirectional.all(16),
                  child: Row(
                    children: [
                      const Icon(Icons.local_fire_department, color: Colors.orange, size: 32),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${data.currentStreak} day streak',
                            style: theme.textTheme.titleMedium,
                          ),
                          Text(
                            '${data.totalXp} XP total',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Due cards count
              Text(
                '${data.dueCardCount} cards due',
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),

              // Primary action
              FilledButton.icon(
                icon: const Icon(Icons.school_outlined),
                label: const Text('Start Review'),
                onPressed: data.dueCardCount > 0
                    ? () => context.push('/review')
                    : null,
              ),
              const SizedBox(height: 12),

              // Secondary actions
              OutlinedButton.icon(
                icon: const Icon(Icons.chat_outlined),
                label: const Text('Practice Conversation'),
                onPressed: () => context.push('/conversation'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                icon: const Icon(Icons.auto_stories_outlined),
                label: const Text('Continue Story'),
                onPressed: () => context.push('/narrative'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                icon: const Icon(Icons.headphones_outlined),
                label: const Text('Listening Practice'),
                onPressed: () => context.push('/listening'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
