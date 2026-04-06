// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$appDatabaseHash() => r'929e01475f7ebe5d6e2b5512f4788bb39ec4e396';

/// Initializes the Drift database. Awaited in main() before runApp.
///
/// Copied from [appDatabase].
@ProviderFor(appDatabase)
final appDatabaseProvider = FutureProvider<AppDatabase>.internal(
  appDatabase,
  name: r'appDatabaseProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$appDatabaseHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AppDatabaseRef = FutureProviderRef<AppDatabase>;
String _$llamaServiceHash() => r'3c277462b24442b46f8a1b4f9e29612c78bc4763';

/// LlamaService is lazy — loaded only when the conversation feature is entered.
/// The provider is invalidated (and the model unloaded) when the app backgrounds.
///
/// Copied from [llamaService].
@ProviderFor(llamaService)
final llamaServiceProvider = FutureProvider<LlamaService>.internal(
  llamaService,
  name: r'llamaServiceProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$llamaServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef LlamaServiceRef = FutureProviderRef<LlamaService>;
String _$whisperServiceHash() => r'5559fe4743b3cc6a258abfd1bf0053dd6e7cae46';

/// WhisperService is lazy — loaded only when pronunciation/conversation is entered.
///
/// Copied from [whisperService].
@ProviderFor(whisperService)
final whisperServiceProvider = FutureProvider<WhisperService>.internal(
  whisperService,
  name: r'whisperServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$whisperServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef WhisperServiceRef = FutureProviderRef<WhisperService>;
String _$cardRepositoryHash() => r'8618a298be201da029484b9944bc54460799430d';

/// See also [cardRepository].
@ProviderFor(cardRepository)
final cardRepositoryProvider =
    AutoDisposeFutureProvider<ICardRepository>.internal(
  cardRepository,
  name: r'cardRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$cardRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CardRepositoryRef = AutoDisposeFutureProviderRef<ICardRepository>;
String _$srsRepositoryHash() => r'faa70a15976a95d8e20271e2101b1de112140d1d';

/// See also [srsRepository].
@ProviderFor(srsRepository)
final srsRepositoryProvider =
    AutoDisposeFutureProvider<ISrsRepository>.internal(
  srsRepository,
  name: r'srsRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$srsRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef SrsRepositoryRef = AutoDisposeFutureProviderRef<ISrsRepository>;
String _$kgRepositoryHash() => r'9de0e2d9c8b80299756aa822035807fcc99df5c6';

/// See also [kgRepository].
@ProviderFor(kgRepository)
final kgRepositoryProvider = AutoDisposeFutureProvider<IKgRepository>.internal(
  kgRepository,
  name: r'kgRepositoryProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$kgRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef KgRepositoryRef = AutoDisposeFutureProviderRef<IKgRepository>;
String _$narrativeRepositoryHash() =>
    r'13e00449a641098910dee89625b4b56304252996';

/// See also [narrativeRepository].
@ProviderFor(narrativeRepository)
final narrativeRepositoryProvider =
    AutoDisposeFutureProvider<INarrativeRepository>.internal(
  narrativeRepository,
  name: r'narrativeRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$narrativeRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef NarrativeRepositoryRef
    = AutoDisposeFutureProviderRef<INarrativeRepository>;
String _$userRepositoryHash() => r'cb427af02d7e6fbd531e6e61d784e75bcfd7f151';

/// See also [userRepository].
@ProviderFor(userRepository)
final userRepositoryProvider =
    AutoDisposeFutureProvider<IUserRepository>.internal(
  userRepository,
  name: r'userRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$userRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef UserRepositoryRef = AutoDisposeFutureProviderRef<IUserRepository>;
String _$getDueCardsUseCaseHash() =>
    r'fd39a3e99710495ac1573c3ff66c0c6906b91460';

/// See also [getDueCardsUseCase].
@ProviderFor(getDueCardsUseCase)
final getDueCardsUseCaseProvider =
    AutoDisposeFutureProvider<GetDueCardsUseCase>.internal(
  getDueCardsUseCase,
  name: r'getDueCardsUseCaseProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getDueCardsUseCaseHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetDueCardsUseCaseRef
    = AutoDisposeFutureProviderRef<GetDueCardsUseCase>;
String _$scheduleCardUseCaseHash() =>
    r'431e434f8280c78fbbb3938376632708d4dd8520';

/// See also [scheduleCardUseCase].
@ProviderFor(scheduleCardUseCase)
final scheduleCardUseCaseProvider =
    AutoDisposeFutureProvider<ScheduleCardUseCase>.internal(
  scheduleCardUseCase,
  name: r'scheduleCardUseCaseProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$scheduleCardUseCaseHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ScheduleCardUseCaseRef
    = AutoDisposeFutureProviderRef<ScheduleCardUseCase>;
String _$generateLessonUseCaseHash() =>
    r'd571245bbf1c4611f9685d82f24c0b5c8a6481b6';

/// See also [generateLessonUseCase].
@ProviderFor(generateLessonUseCase)
final generateLessonUseCaseProvider =
    AutoDisposeFutureProvider<GenerateLessonUseCase>.internal(
  generateLessonUseCase,
  name: r'generateLessonUseCaseProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$generateLessonUseCaseHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GenerateLessonUseCaseRef
    = AutoDisposeFutureProviderRef<GenerateLessonUseCase>;
String _$conversationOrchestratorHash() =>
    r'89cb64d7ecfbcbf3eddce21e7ed7849266eb4490';

/// See also [conversationOrchestrator].
@ProviderFor(conversationOrchestrator)
final conversationOrchestratorProvider =
    AutoDisposeFutureProvider<ConversationOrchestrator>.internal(
  conversationOrchestrator,
  name: r'conversationOrchestratorProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$conversationOrchestratorHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ConversationOrchestratorRef
    = AutoDisposeFutureProviderRef<ConversationOrchestrator>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
