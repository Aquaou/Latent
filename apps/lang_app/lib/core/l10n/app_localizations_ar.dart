// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'لانغ آب';

  @override
  String get onboardingTitle => 'مرحباً بك في LangApp';

  @override
  String get onboardingSelectNativeLanguage => 'ما هي لغتك الأم؟';

  @override
  String get onboardingSelectTargetLanguage => 'ما اللغة التي تريد تعلمها؟';

  @override
  String get onboardingContinue => 'متابعة';

  @override
  String get modelDownloadTitle => 'تنزيل النماذج اللغوية';

  @override
  String get modelDownloadSubtitle =>
      'تتيح هذه النماذج المحادثة والنطق بدون إنترنت. يتطلب التنزيل اتصالاً مرة واحدة.';

  @override
  String get modelDownloadLlm => 'نموذج المحادثة';

  @override
  String get modelDownloadAsr => 'التعرف على الكلام (Whisper)';

  @override
  String get modelDownloadStart => 'تنزيل';

  @override
  String get modelDownloadSkip => 'تخطي الآن';

  @override
  String get modelDownloadVerifying => 'جارٍ التحقق…';

  @override
  String get modelDownloadComplete => 'النموذج جاهز';

  @override
  String get modelDownloadError => 'فشل التنزيل. تحقق من اتصالك وحاول مجدداً.';

  @override
  String modelDownloadInsufficientStorage(String required, String available) {
    return 'مساحة غير كافية. المطلوب: $required، المتاح: $available.';
  }

  @override
  String get dashboardTitle => 'اليوم';

  @override
  String dashboardDueCards(int count) {
    return '$count بطاقات مستحقة';
  }

  @override
  String dashboardStreak(int days) {
    return 'سلسلة $days يوم';
  }

  @override
  String get dashboardStartReview => 'ابدأ المراجعة';

  @override
  String get dashboardPracticeConversation => 'تدريب المحادثة';

  @override
  String get reviewRatingAgain => 'مجدداً';

  @override
  String get reviewRatingHard => 'صعب';

  @override
  String get reviewRatingGood => 'جيد';

  @override
  String get reviewRatingEasy => 'سهل';

  @override
  String get reviewShowAnswer => 'أظهر الإجابة';

  @override
  String get conversationTitle => 'تدريب المحادثة';

  @override
  String get conversationPlaceholder => 'تحدث أو اكتب…';

  @override
  String get pronunciationTitle => 'النطق';

  @override
  String get pronunciationRecord => 'اضغط مع الاستمرار للتحدث';

  @override
  String get pronunciationFeedbackCorrect => 'صحيح';

  @override
  String get pronunciationFeedbackSubstituted => 'قريب — حاول مجدداً';

  @override
  String get pronunciationFeedbackMissing => 'صوت مفقود';

  @override
  String get narrativeTitle => 'القصة';

  @override
  String get narrativeLockedScene =>
      'أكمل المزيد من المراجعات لفتح هذا المشهد.';

  @override
  String get vocabularyTitle => 'المفردات';

  @override
  String get listeningTitle => 'تدريب الاستماع';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsManageModels => 'إدارة النماذج';

  @override
  String get settingsDeleteModel => 'حذف النموذج';

  @override
  String get settingsDailyGoal => 'بطاقات جديدة يومياً';

  @override
  String get featureRequiresModel =>
      'تتطلب هذه الميزة النموذج غير المتصل. انتقل إلى الإعدادات لتنزيله.';
}
