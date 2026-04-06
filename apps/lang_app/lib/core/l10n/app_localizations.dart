import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// The application title
  ///
  /// In en, this message translates to:
  /// **'LangApp'**
  String get appTitle;

  /// No description provided for @onboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to LangApp'**
  String get onboardingTitle;

  /// No description provided for @onboardingSelectNativeLanguage.
  ///
  /// In en, this message translates to:
  /// **'What is your native language?'**
  String get onboardingSelectNativeLanguage;

  /// No description provided for @onboardingSelectTargetLanguage.
  ///
  /// In en, this message translates to:
  /// **'What language do you want to learn?'**
  String get onboardingSelectTargetLanguage;

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// No description provided for @modelDownloadTitle.
  ///
  /// In en, this message translates to:
  /// **'Download Language Models'**
  String get modelDownloadTitle;

  /// No description provided for @modelDownloadSubtitle.
  ///
  /// In en, this message translates to:
  /// **'These models power offline conversation and pronunciation. Download requires internet once.'**
  String get modelDownloadSubtitle;

  /// No description provided for @modelDownloadLlm.
  ///
  /// In en, this message translates to:
  /// **'Conversation model (LLM)'**
  String get modelDownloadLlm;

  /// No description provided for @modelDownloadAsr.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition (Whisper)'**
  String get modelDownloadAsr;

  /// No description provided for @modelDownloadStart.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get modelDownloadStart;

  /// No description provided for @modelDownloadSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get modelDownloadSkip;

  /// No description provided for @modelDownloadVerifying.
  ///
  /// In en, this message translates to:
  /// **'Verifying…'**
  String get modelDownloadVerifying;

  /// No description provided for @modelDownloadComplete.
  ///
  /// In en, this message translates to:
  /// **'Model ready'**
  String get modelDownloadComplete;

  /// No description provided for @modelDownloadError.
  ///
  /// In en, this message translates to:
  /// **'Download failed. Check your connection and try again.'**
  String get modelDownloadError;

  /// No description provided for @modelDownloadInsufficientStorage.
  ///
  /// In en, this message translates to:
  /// **'Not enough storage. {required} required, {available} available.'**
  String modelDownloadInsufficientStorage(String required, String available);

  /// No description provided for @dashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get dashboardTitle;

  /// No description provided for @dashboardDueCards.
  ///
  /// In en, this message translates to:
  /// **'{count} cards due'**
  String dashboardDueCards(int count);

  /// No description provided for @dashboardStreak.
  ///
  /// In en, this message translates to:
  /// **'{days} day streak'**
  String dashboardStreak(int days);

  /// No description provided for @dashboardStartReview.
  ///
  /// In en, this message translates to:
  /// **'Start Review'**
  String get dashboardStartReview;

  /// No description provided for @dashboardPracticeConversation.
  ///
  /// In en, this message translates to:
  /// **'Practice Conversation'**
  String get dashboardPracticeConversation;

  /// No description provided for @reviewRatingAgain.
  ///
  /// In en, this message translates to:
  /// **'Again'**
  String get reviewRatingAgain;

  /// No description provided for @reviewRatingHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get reviewRatingHard;

  /// No description provided for @reviewRatingGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get reviewRatingGood;

  /// No description provided for @reviewRatingEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get reviewRatingEasy;

  /// No description provided for @reviewShowAnswer.
  ///
  /// In en, this message translates to:
  /// **'Show Answer'**
  String get reviewShowAnswer;

  /// No description provided for @conversationTitle.
  ///
  /// In en, this message translates to:
  /// **'Conversation Practice'**
  String get conversationTitle;

  /// No description provided for @conversationPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Speak or type…'**
  String get conversationPlaceholder;

  /// No description provided for @pronunciationTitle.
  ///
  /// In en, this message translates to:
  /// **'Pronunciation'**
  String get pronunciationTitle;

  /// No description provided for @pronunciationRecord.
  ///
  /// In en, this message translates to:
  /// **'Hold to speak'**
  String get pronunciationRecord;

  /// No description provided for @pronunciationFeedbackCorrect.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get pronunciationFeedbackCorrect;

  /// No description provided for @pronunciationFeedbackSubstituted.
  ///
  /// In en, this message translates to:
  /// **'Close — try again'**
  String get pronunciationFeedbackSubstituted;

  /// No description provided for @pronunciationFeedbackMissing.
  ///
  /// In en, this message translates to:
  /// **'Sound missing'**
  String get pronunciationFeedbackMissing;

  /// No description provided for @narrativeTitle.
  ///
  /// In en, this message translates to:
  /// **'Story'**
  String get narrativeTitle;

  /// No description provided for @narrativeLockedScene.
  ///
  /// In en, this message translates to:
  /// **'Complete more reviews to unlock this scene.'**
  String get narrativeLockedScene;

  /// No description provided for @vocabularyTitle.
  ///
  /// In en, this message translates to:
  /// **'Vocabulary'**
  String get vocabularyTitle;

  /// No description provided for @listeningTitle.
  ///
  /// In en, this message translates to:
  /// **'Listening Practice'**
  String get listeningTitle;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsManageModels.
  ///
  /// In en, this message translates to:
  /// **'Manage Models'**
  String get settingsManageModels;

  /// No description provided for @settingsDeleteModel.
  ///
  /// In en, this message translates to:
  /// **'Delete model'**
  String get settingsDeleteModel;

  /// No description provided for @settingsDailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily new cards'**
  String get settingsDailyGoal;

  /// No description provided for @featureRequiresModel.
  ///
  /// In en, this message translates to:
  /// **'This feature requires the offline model. Go to Settings to download it.'**
  String get featureRequiresModel;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
