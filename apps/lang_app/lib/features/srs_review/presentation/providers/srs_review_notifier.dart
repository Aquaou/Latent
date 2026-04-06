import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/di/providers.dart';

part 'srs_review_notifier.g.dart';

class SrsReviewData {
  const SrsReviewData({
    required this.currentCard,
    required this.showAnswer,
    required this.reviewedCount,
    required this.totalCount,
    required this.isSessionComplete,
  });

  final LangCard currentCard;
  final bool showAnswer;
  final int reviewedCount;
  final int totalCount;
  final bool isSessionComplete;

  double get progress =>
      totalCount == 0 ? 1.0 : reviewedCount / totalCount;

  SrsReviewData copyWith({
    LangCard? currentCard,
    bool? showAnswer,
    int? reviewedCount,
    bool? isSessionComplete,
  }) =>
      SrsReviewData(
        currentCard: currentCard ?? this.currentCard,
        showAnswer: showAnswer ?? this.showAnswer,
        reviewedCount: reviewedCount ?? this.reviewedCount,
        totalCount: totalCount,
        isSessionComplete: isSessionComplete ?? this.isSessionComplete,
      );
}

@riverpod
class SrsReviewNotifier extends _$SrsReviewNotifier {
  List<int> _cardIds = [];
  int _currentIndex = 0;

  @override
  Future<SrsReviewData> build() async {
    final getDueCards = await ref.watch(getDueCardsUseCaseProvider.future);
    final cardRepo = await ref.watch(cardRepositoryProvider.future);

    _cardIds = await getDueCards.execute(DateTime.now());
    if (_cardIds.isEmpty) {
      return SrsReviewData(
        currentCard: LangCard(
          id: 0,
          targetLang: 'No cards due today!',
          nativeLang: '',
          cardType: CardType.sentence,
          createdAt: DateTime.now(),
        ),
        showAnswer: false,
        reviewedCount: 0,
        totalCount: 0,
        isSessionComplete: true,
      );
    }

    final cards = await cardRepo.getCards(_cardIds);
    _currentIndex = 0;

    return SrsReviewData(
      currentCard: cards.first,
      showAnswer: false,
      reviewedCount: 0,
      totalCount: _cardIds.length,
      isSessionComplete: false,
    );
  }

  void revealAnswer() {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(current.copyWith(showAnswer: true));
  }

  Future<void> rate(int rating) async {
    final current = state.valueOrNull;
    if (current == null || current.isSessionComplete) return;

    final scheduleCard = await ref.read(scheduleCardUseCaseProvider.future);
    await scheduleCard.execute(
      cardId: _cardIds[_currentIndex],
      rating: rating,
      now: DateTime.now(),
    );

    _currentIndex++;
    final newReviewedCount = current.reviewedCount + 1;

    if (_currentIndex >= _cardIds.length) {
      state = AsyncData(current.copyWith(
        reviewedCount: newReviewedCount,
        isSessionComplete: true,
      ));
      return;
    }

    final cardRepo = await ref.read(cardRepositoryProvider.future);
    final cards = await cardRepo.getCards(_cardIds);
    state = AsyncData(SrsReviewData(
      currentCard: cards[_currentIndex],
      showAnswer: false,
      reviewedCount: newReviewedCount,
      totalCount: current.totalCount,
      isSessionComplete: false,
    ));
  }
}
