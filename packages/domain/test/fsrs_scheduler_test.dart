import 'package:domain/domain.dart';
import 'package:test/test.dart';

void main() {
  late FsrsScheduler scheduler;
  late FsrsGlobalParams defaultParams;

  setUp(() {
    defaultParams = FsrsGlobalParams.defaults();
    scheduler = FsrsScheduler(params: defaultParams);
  });

  group('FsrsScheduler — new card', () {
    test('rating Again sets state to learning with 0-day interval', () {
      final state = SrsCardState.initial(1);
      final next = scheduler.schedule(state, 1, DateTime(2024, 1, 1));
      expect(next.state, SrsState.learning);
      expect(next.scheduledDays, 0);
      expect(next.reps, 1);
      expect(next.lapses, 1);
    });

    test('rating Easy sets state to review with multi-day interval', () {
      final state = SrsCardState.initial(1);
      final next = scheduler.schedule(state, 4, DateTime(2024, 1, 1));
      expect(next.state, SrsState.review);
      expect(next.scheduledDays, greaterThanOrEqualTo(4));
    });

    test('rating Good sets state to learning', () {
      final state = SrsCardState.initial(1);
      final next = scheduler.schedule(state, 3, DateTime(2024, 1, 1));
      expect(next.state, SrsState.learning);
    });

    test('difficulty is initialized within [1, 10] for all ratings', () {
      final state = SrsCardState.initial(1);
      for (final rating in [1, 2, 3, 4]) {
        final next = scheduler.schedule(state, rating, DateTime(2024, 1, 1));
        expect(next.difficulty, inInclusiveRange(1.0, 10.0),
            reason: 'rating $rating');
      }
    });

    test('stability is positive for all ratings', () {
      final state = SrsCardState.initial(1);
      for (final rating in [1, 2, 3, 4]) {
        final next = scheduler.schedule(state, rating, DateTime(2024, 1, 1));
        expect(next.stability, greaterThan(0),
            reason: 'rating $rating');
      }
    });
  });

  group('FsrsScheduler — review card', () {
    SrsCardState _reviewCard() => const SrsCardState(
          cardId: 1,
          stability: 10.0,
          difficulty: 5.0,
          elapsedDays: 10,
          scheduledDays: 10,
          reps: 5,
          lapses: 0,
          state: SrsState.review,
          due: null,
        ).copyWith(due: DateTime(2024, 1, 11));

    test('rating Good on review card stays in review', () {
      final next = scheduler.schedule(_reviewCard(), 3, DateTime(2024, 1, 11));
      expect(next.state, SrsState.review);
    });

    test('rating Again on review card moves to relearning', () {
      final next = scheduler.schedule(_reviewCard(), 1, DateTime(2024, 1, 11));
      expect(next.state, SrsState.relearning);
      expect(next.lapses, 1);
    });

    test('review with Good increases stability', () {
      final card = _reviewCard();
      final next = scheduler.schedule(card, 3, DateTime(2024, 1, 11));
      expect(next.stability, greaterThan(card.stability));
    });

    test('review Easy gives longer interval than Good', () {
      final card = _reviewCard();
      final good = scheduler.schedule(card, 3, DateTime(2024, 1, 11));
      final easy = scheduler.schedule(card, 4, DateTime(2024, 1, 11));
      expect(easy.scheduledDays, greaterThanOrEqualTo(good.scheduledDays));
    });
  });

  group('FsrsScheduler — predictRetrievability', () {
    test('returns 1.0 at 0 days elapsed', () {
      final state = SrsCardState.initial(1).copyWith(stability: 10.0);
      expect(scheduler.predictRetrievability(state, 0), closeTo(1.0, 0.01));
    });

    test('returns lower value at higher elapsed days', () {
      final state = SrsCardState.initial(1).copyWith(stability: 10.0);
      final r0 = scheduler.predictRetrievability(state, 0);
      final r10 = scheduler.predictRetrievability(state, 10);
      expect(r10, lessThan(r0));
    });

    test('returns 0 for zero stability', () {
      final state = SrsCardState.initial(1); // stability = 0
      expect(scheduler.predictRetrievability(state, 5), 0.0);
    });
  });

  group('UpdateStreakUseCase', () {
    // Tested with a mock repository via in-memory implementation.
    // See integration tests for full streak flow.
  });

  group('TeacherFadingController', () {
    late TeacherFadingController controller;

    setUp(() => controller = const TeacherFadingController());

    test('returns level 1 for empty node list', () {
      expect(controller.sessionFadingLevel([]), 1);
    });

    test('returns level 1 when min proficiency < 0.4', () {
      final nodes = [
        const KgNode(
          id: 1, conceptType: KgNodeType.word,
          conceptKey: 'word.hello', label: 'hello', proficiency: 0.3,
        ),
        const KgNode(
          id: 2, conceptType: KgNodeType.word,
          conceptKey: 'word.bye', label: 'bye', proficiency: 0.8,
        ),
      ];
      expect(controller.sessionFadingLevel(nodes), 1);
    });

    test('returns level 5 when all nodes proficiency >= 0.9', () {
      final nodes = [
        const KgNode(
          id: 1, conceptType: KgNodeType.word,
          conceptKey: 'word.hello', label: 'hello', proficiency: 0.95,
        ),
      ];
      expect(controller.sessionFadingLevel(nodes), 5);
    });
  });
}
