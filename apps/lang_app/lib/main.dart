import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/di/providers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize the database and other infrastructure before runApp.
  final container = ProviderContainer();
  await container.read(appDatabaseProvider.future);

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const LangApp(),
    ),
  );
}
