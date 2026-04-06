/// Domain package — pure Dart, zero Flutter dependency.
/// Contains entities, repository interfaces, use cases, and services.
library domain;

// Entities
export 'src/entities/card.dart';
export 'src/entities/srs_card_state.dart';
export 'src/entities/kg_node.dart';
export 'src/entities/kg_edge.dart';
export 'src/entities/user_profile.dart';
export 'src/entities/streak_state.dart';
export 'src/entities/narrative_scene.dart';
export 'src/entities/conversation_turn.dart';
export 'src/entities/pronunciation_feedback.dart';
export 'src/entities/vocabulary_cluster.dart';

// Repository interfaces (ports)
export 'src/repositories/i_card_repository.dart';
export 'src/repositories/i_srs_repository.dart';
export 'src/repositories/i_kg_repository.dart';
export 'src/repositories/i_narrative_repository.dart';
export 'src/repositories/i_user_repository.dart';

// Service interfaces
export 'src/services/i_llama_service.dart';
export 'src/services/i_whisper_service.dart';

// Services (pure Dart implementations)
export 'src/services/fsrs_scheduler.dart';
export 'src/services/teacher_fading_controller.dart';
export 'src/services/pronunciation_analyzer.dart';
export 'src/services/conversation_context_manager.dart';

// Use cases
export 'src/use_cases/get_due_cards_use_case.dart';
export 'src/use_cases/schedule_card_use_case.dart';
export 'src/use_cases/generate_lesson_use_case.dart';
export 'src/use_cases/conversation_orchestrator.dart';
export 'src/use_cases/update_kg_proficiency_use_case.dart';
export 'src/use_cases/narrative_unlock_use_case.dart';
export 'src/use_cases/update_streak_use_case.dart';
