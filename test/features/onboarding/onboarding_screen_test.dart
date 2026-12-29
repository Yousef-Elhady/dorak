import 'package:dorak/app.dart';
import 'package:dorak/core/constants/asset_paths.dart';
import 'package:dorak/core/network/token_storage.dart';
import 'package:dorak/features/auth/presentation/providers/auth_providers.dart';
import 'package:dorak/features/onboarding/presentation/providers/onboarding_providers.dart';
import 'package:dorak/features/onboarding/presentation/widgets/onboarding_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _NoSessionTokenStorage implements TokenStorage {
  @override
  Future<String?> getAccessToken() async => null;

  @override
  Future<String?> getRefreshToken() async => null;

  @override
  Future<void> saveTokens({
    required String accessToken,
    String? refreshToken,
  }) async {}

  @override
  Future<void> clearTokens() async {}
}

Widget _buildTestApp({InMemoryOnboardingStorage? onboardingStorage}) {
  return ProviderScope(
    overrides: [
      tokenStorageProvider.overrideWithValue(_NoSessionTokenStorage()),
      onboardingStorageProvider.overrideWithValue(
        onboardingStorage ?? InMemoryOnboardingStorage(initialSeen: false),
      ),
    ],
    child: const App(),
  );
}

void main() {
  group('OnboardingScreen', () {
    testWidgets(
      'renders Step 1 in Arabic RTL by default and uses AssetImage app icon on Family Circle card',
      (tester) async {
        await tester.pumpWidget(_buildTestApp());
        await tester.pumpAndSettle();

        expect(find.text('أنشئ جمعيتك بسهولة'), findsOneWidget);
        expect(find.text('جمعية العائلة'), findsOneWidget);
        expect(find.text('قرعة عادلة'), findsOneWidget);
        expect(find.text('dorak.app/j/4829'), findsOneWidget);

        // Verify RTL directionality on Arabic step
        final stepContext =
            tester.element(find.byKey(const Key('onboarding_step_1')));
        expect(Directionality.of(stepContext), TextDirection.rtl);

        // Verify Family Circle card displays the bundled AssetImage app icon
        final iconFinder = find.byKey(const Key('family_circle_app_icon'));
        expect(iconFinder, findsOneWidget);
        final imageWidget = tester.widget<Image>(iconFinder);
        expect(imageWidget.image, const AssetImage(AssetPaths.appIcon));
      },
    );

    testWidgets(
      'FamilyCirclePreviewCard also accepts a NetworkImage provider',
      (tester) async {
        const customNetworkIcon =
            NetworkImage('https://example.com/dorak-icon.png');

        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: FamilyCirclePreviewCard(circleIconImage: customNetworkIcon),
            ),
          ),
        );

        final imageWidget = tester.widget<Image>(
          find.byKey(const Key('family_circle_app_icon')),
        );
        expect(imageWidget.image, customNetworkIcon);
      },
    );

    testWidgets(
      'switches live between Arabic RTL and English LTR and toggles Light/Dark theme',
      (tester) async {
        await tester.pumpWidget(_buildTestApp());
        await tester.pumpAndSettle();

        // Tap English pill on Step 1
        await tester.tap(find.byKey(const Key('onboarding_lang_en')));
        await tester.pumpAndSettle();

        expect(find.text('Create your circle effortlessly'), findsOneWidget);
        expect(find.text('Family Circle'), findsOneWidget);
        expect(find.text('Fair Draw'), findsOneWidget);
        expect(find.text('Next'), findsOneWidget);

        final enContext =
            tester.element(find.byKey(const Key('onboarding_step_1')));
        expect(Directionality.of(enContext), TextDirection.ltr);
        expect(Theme.of(enContext).brightness, Brightness.light);

        // Toggle Dark Mode via header button
        await tester.tap(find.byKey(const Key('onboarding_theme_toggle')));
        await tester.pumpAndSettle();

        final darkContext =
            tester.element(find.byKey(const Key('onboarding_step_1')));
        expect(Theme.of(darkContext).brightness, Brightness.dark);

        // Toggle back to Arabic via header language button
        await tester.tap(
          find.byKey(const Key('onboarding_header_lang_toggle')),
        );
        await tester.pumpAndSettle();

        expect(find.text('أنشئ جمعيتك بسهولة'), findsOneWidget);
        final arContext =
            tester.element(find.byKey(const Key('onboarding_step_1')));
        expect(Directionality.of(arContext), TextDirection.rtl);
      },
    );

    testWidgets(
      'walks through all 3 steps and navigates to Sign Up from final primary CTA',
      (tester) async {
        final storage = InMemoryOnboardingStorage(initialSeen: false);
        await tester.pumpWidget(_buildTestApp(onboardingStorage: storage));
        await tester.pumpAndSettle();

        // Step 1 -> Step 2
        await tester.tap(find.byKey(const Key('onboarding_primary_cta')));
        await tester.pumpAndSettle();

        expect(find.text('تابع المدفوعات بوضوح'), findsOneWidget);
        expect(find.text('تم الدفع'), findsOneWidget);
        expect(find.text('قيد الانتظار'), findsOneWidget);
        expect(find.byKey(const Key('onboarding_back_button')), findsOneWidget);

        // Step 2 -> Step 3
        await tester.tap(find.byKey(const Key('onboarding_primary_cta')));
        await tester.pumpAndSettle();

        expect(find.text('تنبيهات في ميعادها'), findsOneWidget);
        expect(find.text('إنشاء حساب جديد'), findsOneWidget);
        expect(find.text('لديك حساب بالفعل؟ تسجيل الدخول'), findsOneWidget);
        expect(find.byKey(const Key('onboarding_skip_button')), findsNothing);

        // Tap Create Account -> routes to /sign-up and persists onboarding seen
        await tester.tap(find.byKey(const Key('onboarding_primary_cta')));
        await tester.pumpAndSettle();

        expect(find.text('Sign Up'), findsWidgets);
        expect(await storage.hasSeenOnboarding(), isTrue);
      },
    );

    testWidgets(
      'final step Sign In link completes onboarding and routes to Sign In',
      (tester) async {
        final storage = InMemoryOnboardingStorage(initialSeen: false);
        await tester.pumpWidget(_buildTestApp(onboardingStorage: storage));
        await tester.pumpAndSettle();

        // Jump straight to Step 3 via step indicator dot
        await tester.tap(find.byKey(const Key('onboarding_dot_2')));
        await tester.pumpAndSettle();

        expect(find.text('تنبيهات في ميعادها'), findsOneWidget);

        await tester.tap(find.byKey(const Key('onboarding_sign_in_link')));
        await tester.pumpAndSettle();

        expect(find.text('Sign In'), findsWidgets);
        expect(await storage.hasSeenOnboarding(), isTrue);
      },
    );
  });
}
