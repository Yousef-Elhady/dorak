import 'package:material_ui/material_ui.dart';

/// Strongly-typed bilingual copy matching `app_ar.arb` and `app_en.arb`.
@immutable
class AppStrings {
  const AppStrings._(this.languageCode);

  factory AppStrings.ofLocale(Locale locale) =>
      locale.languageCode == 'en' ? en : ar;

  final String languageCode;
  bool get isArabic => languageCode == 'ar';

  static const AppStrings ar = AppStrings._('ar');
  static const AppStrings en = AppStrings._('en');

  String get appName => isArabic ? 'دورك' : 'Dorak';
  String get skip => isArabic ? 'تخطي' : 'Skip';
  String get next => isArabic ? 'التالي' : 'Next';
  String get back => isArabic ? 'رجوع' : 'Back';
  String get switchLanguageLabel => isArabic ? 'EN' : 'عربي';
  String get languageArabic => 'العربية';
  String get languageEnglish => 'English';
  String get toggleThemeTooltip =>
      isArabic ? 'تبديل الوضع الليلي' : 'Toggle dark mode';
  String get toggleLanguageTooltip =>
      isArabic ? 'تبديل اللغة' : 'Switch language';

  // Onboarding Step 1
  String get onboardingStep1CardTitle =>
      isArabic ? 'جمعية العائلة' : 'Family Circle';
  String get onboardingStep1CardMeta =>
      isArabic ? '١,٠٠٠ ج.م / شهر • ٦ أفراد' : '1,000 EGP / mo • 6 members';
  String get onboardingStep1DrawBadge =>
      isArabic ? 'قرعة عادلة' : 'Fair Draw';
  String get onboardingStep1InviteUrl => 'dorak.app/j/4829';
  String get onboardingStep1InviteChip =>
      isArabic ? 'دعوة برابط' : 'Invite link';
  String get onboardingStep1Headline =>
      isArabic ? 'أنشئ جمعيتك بسهولة' : 'Create your circle effortlessly';
  String get onboardingStep1Body => isArabic
      ? 'حدد القسط الشهري وعدد الأشهر، وادعُ أهلك وأصحابك برابط واحد مع ترتيب أو قرعة عادلة.'
      : 'Set the monthly share and duration, invite family & friends with one link, and organize turns fairly.';

  // Onboarding Step 2
  String get onboardingStep2TurnLabel =>
      isArabic ? 'دورك في القبض • الشهر ٤' : 'Your payout turn • Month 4';
  String get onboardingStep2ProgressLabel =>
      isArabic ? '٦ من ٨ دفعوا' : '6 of 8 paid';
  String get onboardingStep2Member1 => 'dummy';
  String get onboardingStep2Member2 => 'dummy 2';
  String get onboardingStep2StatusPaid => isArabic ? 'تم الدفع' : 'Paid';
  String get onboardingStep2StatusPending =>
      isArabic ? 'قيد الانتظار' : 'Pending';
  String get onboardingStep2Headline =>
      isArabic ? 'تابع المدفوعات بوضوح' : 'Track payments clearly';
  String get onboardingStep2Body => isArabic
      ? 'اعرف مين دفع ومين لسه، وتابع إيصالات الدفع وموعد دورك في القبض في أي وقت.'
      : 'See who has paid, who is pending, payment proofs, and when your payout turn arrives anytime.';

  // Onboarding Step 3
  String get onboardingStep3Rem1Title =>
      isArabic ? 'تذكير لطيف بموعد القسط' : 'Gentle payment reminder';
  String get onboardingStep3Rem1Desc => isArabic
      ? 'قسط جمعية العائلة مستحق غداً • ١,٠٠٠ ج.م'
      : 'Family Circle share due tomorrow • 1,000 EGP';
  String get onboardingStep3Rem2Title =>
      isArabic ? 'موعد قبضك قريب' : 'Payout turn coming up';
  String get onboardingStep3Rem2Desc => isArabic
      ? 'دورك في القبض بعد ٣ أيام • ٦,٠٠٠ ج.م'
      : 'Your payout arrives in 3 days • 6,000 EGP';
  String get onboardingStep3Headline =>
      isArabic ? 'تنبيهات في ميعادها' : 'Get timely reminders';
  String get onboardingStep3Body => isArabic
      ? 'تذكيرات لطيفة قبل موعد القسط أو القبض عشان مفيش حاجة تفوتك.'
      : 'Gentle reminders before every due date and payout so nothing slips by.';
  String get onboardingCreateAccountCta =>
      isArabic ? 'إنشاء حساب جديد' : 'Create Account';
  String get onboardingSignInPrompt => isArabic
      ? 'لديك حساب بالفعل؟ تسجيل الدخول'
      : 'Already have an account? Sign in';
}

class AppStringsScope extends InheritedWidget {
  const AppStringsScope({
    super.key,
    required this.locale,
    required super.child,
  });

  final Locale locale;

  static AppStrings of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<AppStringsScope>();
    final locale = scope?.locale ?? const Locale('ar');
    return AppStrings.ofLocale(locale);
  }

  @override
  bool updateShouldNotify(AppStringsScope oldWidget) =>
      oldWidget.locale != locale;
}

extension AppL10nX on BuildContext {
  AppStrings get l10n => AppStringsScope.of(this);
  bool get isArabic => l10n.isArabic;
}
