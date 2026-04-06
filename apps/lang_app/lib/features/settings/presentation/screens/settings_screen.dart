import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const _SectionHeader('Models'),
          _ModelTile(
            name: 'Conversation model (LLM)',
            fileName: 'llm.gguf',
          ),
          _ModelTile(
            name: 'Speech recognition (Whisper)',
            fileName: 'whisper.bin',
          ),
          const Divider(),
          const _SectionHeader('Learning'),
          ListTile(
            leading: const Icon(Icons.style_outlined),
            title: const Text('Daily new cards'),
            trailing: const Text('20'),
            onTap: () {},
          ),
          const Divider(),
          const _SectionHeader('About'),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Version'),
            trailing: const Text('1.0.0'),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 4),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
    );
  }
}

class _ModelTile extends StatefulWidget {
  const _ModelTile({required this.name, required this.fileName});
  final String name;
  final String fileName;

  @override
  State<_ModelTile> createState() => _ModelTileState();
}

class _ModelTileState extends State<_ModelTile> {
  bool _exists = false;
  String _sizeStr = '';

  @override
  void initState() {
    super.initState();
    _checkModel();
  }

  Future<void> _checkModel() async {
    final dir = await getApplicationSupportDirectory();
    final file = File('${dir.path}/models/${widget.fileName}');
    if (file.existsSync()) {
      final bytes = file.lengthSync();
      setState(() {
        _exists = true;
        _sizeStr = '${(bytes / 1e9).toStringAsFixed(1)} GB';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(_exists ? Icons.check_circle : Icons.download_outlined,
          color: _exists ? Colors.green : null),
      title: Text(widget.name),
      subtitle: _exists ? Text(_sizeStr) : const Text('Not downloaded'),
      trailing: _exists
          ? IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _deleteModel(context),
            )
          : null,
    );
  }

  Future<void> _deleteModel(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete model?'),
        content: Text('${widget.name} will be deleted. '
            'Conversation and pronunciation features will be unavailable '
            'until you re-download.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel')),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Delete')),
        ],
      ),
    );
    if (confirmed == true) {
      final dir = await getApplicationSupportDirectory();
      final file = File('${dir.path}/models/${widget.fileName}');
      if (file.existsSync()) file.deleteSync();
      _checkModel();
    }
  }
}
