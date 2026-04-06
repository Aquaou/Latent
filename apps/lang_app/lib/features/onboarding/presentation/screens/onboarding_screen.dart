import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  String? _nativeLang;
  String? _targetLang;

  static const _languages = [
    ('en', 'English'),
    ('ar', 'Arabic'),
    ('es', 'Spanish'),
    ('fr', 'French'),
    ('de', 'German'),
    ('zh', 'Chinese (Simplified)'),
    ('ja', 'Japanese'),
    ('ko', 'Korean'),
    ('pt', 'Portuguese'),
    ('ru', 'Russian'),
    ('hi', 'Hindi'),
    ('he', 'Hebrew'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Text(
                'Welcome to LangApp',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Learn any language — fully offline.',
                style: theme.textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              _LanguageDropdown(
                label: 'Your native language',
                value: _nativeLang,
                languages: _languages,
                onChanged: (v) => setState(() => _nativeLang = v),
              ),
              const SizedBox(height: 16),
              _LanguageDropdown(
                label: 'Language to learn',
                value: _targetLang,
                languages: _languages
                    .where((l) => l.$1 != _nativeLang)
                    .toList(),
                onChanged: (v) => setState(() => _targetLang = v),
              ),
              const Spacer(),
              FilledButton(
                onPressed: (_nativeLang != null && _targetLang != null)
                    ? () => context.go('/model-download')
                    : null,
                child: const Text('Continue'),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguageDropdown extends StatelessWidget {
  const _LanguageDropdown({
    required this.label,
    required this.value,
    required this.languages,
    required this.onChanged,
  });

  final String label;
  final String? value;
  final List<(String, String)> languages;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      items: languages
          .map((l) => DropdownMenuItem(value: l.$1, child: Text(l.$2)))
          .toList(),
      onChanged: onChanged,
    );
  }
}
