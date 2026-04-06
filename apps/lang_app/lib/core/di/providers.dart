import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:llama_flutter/llama_flutter.dart';
import 'package:whisper_flutter/whisper_flutter.dart';
import 'package:path_provider/path_provider.dart';

part 'providers.g.dart';

// ---------------------------------------------------------------------------
// Infrastructure
// ---------------------------------------------------------------------------

/// Initializes the Drift database. Awaited in main() before runApp.
@Riverpod(keepAlive: true)
Future<AppDatabase> appDatabase(Ref ref) async {
  final dir = await getApplicationSupportDirectory();
  return AppDatabase.create(dir.path);
}

/// LlamaService is lazy — loaded only when the conversation feature is entered.
/// The provider is invalidated (and the model unloaded) when the app backgrounds.
@Riverpod(keepAlive: true)
Future<LlamaService> llamaService(Ref ref) async {
  final dir = await getApplicationSupportDirectory();
  final modelPath = '${dir.path}/models/llm.gguf';
  final service = LlamaService();
  await service.loadModel(modelPath);
  ref.onDispose(service.dispose);
  return service;
}

/// WhisperService is lazy — loaded only when pronunciation/conversation is entered.
@Riverpod(keepAlive: true)
Future<WhisperService> whisperService(Ref ref) async {
  final dir = await getApplicationSupportDirectory();
  final modelPath = '${dir.path}/models/whisper.bin';
  final service = WhisperService();
  await service.loadModel(modelPath);
  ref.onDispose(service.dispose);
  return service;
}

// ---------------------------------------------------------------------------
// Repositories (depend on the database)
// ---------------------------------------------------------------------------

@riverpod
Future<ICardRepository> cardRepository(Ref ref) async {
  final db = await ref.watch(appDatabaseProvider.future);
  return CardRepository(db);
}

@riverpod
Future<ISrsRepository> srsRepository(Ref ref) async {
  final db = await ref.watch(appDatabaseProvider.future);
  return SrsRepository(db);
}

@riverpod
Future<IKgRepository> kgRepository(Ref ref) async {
  final db = await ref.watch(appDatabaseProvider.future);
  return KgRepository(db);
}

@riverpod
Future<INarrativeRepository> narrativeRepository(Ref ref) async {
  final db = await ref.watch(appDatabaseProvider.future);
  return NarrativeRepository(db);
}

@riverpod
Future<IUserRepository> userRepository(Ref ref) async {
  final db = await ref.watch(appDatabaseProvider.future);
  return UserRepository(db);
}

// ---------------------------------------------------------------------------
// Use Cases (depend on repositories)
// ---------------------------------------------------------------------------

@riverpod
Future<GetDueCardsUseCase> getDueCardsUseCase(Ref ref) async {
  final srs = await ref.watch(srsRepositoryProvider.future);
  final kg = await ref.watch(kgRepositoryProvider.future);
  return GetDueCardsUseCase(srsRepository: srs, kgRepository: kg);
}

@riverpod
Future<ScheduleCardUseCase> scheduleCardUseCase(Ref ref) async {
  final srs = await ref.watch(srsRepositoryProvider.future);
  final kg = await ref.watch(kgRepositoryProvider.future);
  return ScheduleCardUseCase(srsRepository: srs, kgRepository: kg);
}

@riverpod
Future<GenerateLessonUseCase> generateLessonUseCase(Ref ref) async {
  final kg = await ref.watch(kgRepositoryProvider.future);
  final cards = await ref.watch(cardRepositoryProvider.future);
  final narrative = await ref.watch(narrativeRepositoryProvider.future);
  return GenerateLessonUseCase(
    kgRepository: kg,
    cardRepository: cards,
    narrativeRepository: narrative,
  );
}

@riverpod
Future<ConversationOrchestrator> conversationOrchestrator(Ref ref) async {
  final llama = await ref.watch(llamaServiceProvider.future);
  final kg = await ref.watch(kgRepositoryProvider.future);
  final narrative = await ref.watch(narrativeRepositoryProvider.future);
  return ConversationOrchestrator(
    llamaService: llama,
    kgRepository: kg,
    narrativeRepository: narrative,
  );
}
