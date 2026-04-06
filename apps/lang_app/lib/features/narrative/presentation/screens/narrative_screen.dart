import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NarrativeScreen extends ConsumerWidget {
  const NarrativeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Story')),
      body: const Center(
        child: Text('Narrative / RPG system — implementation in progress.'),
      ),
    );
  }
}
