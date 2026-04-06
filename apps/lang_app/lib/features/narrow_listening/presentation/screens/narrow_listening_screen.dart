import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NarrowListeningScreen extends ConsumerWidget {
  const NarrowListeningScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Listening Practice')),
      body: const Center(
        child: Text('Narrow listening module — implementation in progress.'),
      ),
    );
  }
}
