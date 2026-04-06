// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'LangApp';

  @override
  String get onboardingTitle => 'Welcome to LangApp';

  @override
  String get onboardingSelectNativeLanguage => 'What is your native language?';

  @override
  String get onboardingSelectTargetLanguage =>
      'What language do you want to learn?';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get modelDownloadTitle => 'Download Language Models';

  @override
  String get modelDownloadSubtitle =>
      'These models power offline conversation and pronunciation. Download requires internet once.';

  @override
  String get modelDownloadLlm => 'Conversation model (LLM)';

  @override
  String get modelDownloadAsr => 'Speech recognition (Whisper)';

  @override
  String get modelDownloadStart => 'Download';

  @override
  String get modelDownloadSkip => 'Skip for now';

  @override
  String get modelDownloadVerifying => 'Verifying…';

  @override
  String get modelDownloadComplete => 'Model ready';

  @override
  String get modelDownloadError =>
      'Download failed. Check your connection and try again.';

  @override
  String modelDownloadInsufficientStorage(String required, String available) {
    return 'Not enough storage. $required required, $available available.';
  }

  @override
  String get dashboardTitle => 'Today';

  @override
  String dashboardDueCards(int count) {
    return '$count cards due';
  }

  @override
  String dashboardStreak(int days) {
    return '$days day streak';
  }

  @override
  String get dashboardStartReview => 'Start Review';

  @override
  String get dashboardPracticeConversation => 'Practice Conversation';

  @override
  String get reviewRatingAgain => 'Again';

  @override
  String get reviewRatingHard => 'Hard';

  @override
  String get reviewRatingGood => 'Good';

  @override
  String get reviewRatingEasy => 'Easy';

  @override
  String get reviewShowAnswer => 'Show Answer';

  @override
  String get conversationTitle => 'Conversation Practice';

  @override
  String get conversationPlaceholder => 'Speak or type…';

  @override
  String get pronunciationTitle => 'Pronunciation';

  @override
  String get pronunciationRecord => 'Hold to speak';

  @override
  String get pronunciationFeedbackCorrect => 'Correct';

  @override
  String get pronunciationFeedbackSubstituted => 'Close — try again';

  @override
  String get pronunciationFeedbackMissing => 'Sound missing';

  @override
  String get narrativeTitle => 'Story';

  @override
  String get narrativeLockedScene =>
      'Complete more reviews to unlock this scene.';

  @override
  String get vocabularyTitle => 'Vocabulary';

  @override
  String get listeningTitle => 'Listening Practice';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsManageModels => 'Manage Models';

  @override
  String get settingsDeleteModel => 'Delete model';

  @override
  String get settingsDailyGoal => 'Daily new cards';

  @override
  String get featureRequiresModel =>
      'This feature requires the offline model. Go to Settings to download it.';
}
