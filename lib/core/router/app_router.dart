import 'package:dorak/features/onboarding/presentation/providers/onboarding_providers.dart';
import 'package:dorak/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String signIn = '/sign-in';
  static const String signUp = '/sign-up';
  static const String home = '/home';

  static const Set<String> auth = {signIn, signUp};
  static const Set<String> public = {onboarding, signIn, signUp};
}

enum AuthStatus { unknown, authenticated, unauthenticated }

String? authRedirect({
  required AuthStatus status,
  required String location,
  OnboardingStatus onboardingStatus = OnboardingStatus.seen,
}) {
  final isSplash = location == AppRoutes.splash;
  final isOnboarding = location == AppRoutes.onboarding;
  final isAuth = AppRoutes.auth.contains(location);
  final isPublic = AppRoutes.public.contains(location);

  return switch (status) {
    AuthStatus.unknown => isSplash ? null : AppRoutes.splash,
    AuthStatus.authenticated => (isSplash || isPublic) ? AppRoutes.home : null,
    AuthStatus.unauthenticated => switch (onboardingStatus) {
        OnboardingStatus.unknown => isSplash ? null : AppRoutes.splash,
        OnboardingStatus.unseen =>
          isOnboarding ? null : AppRoutes.onboarding,
        OnboardingStatus.seen => isAuth ? null : AppRoutes.signIn,
      },
  };
}

GoRouter createAppRouter({
  required AuthStatus Function() getAuthStatus,
  OnboardingStatus Function()? getOnboardingStatus,
  Listenable? refreshListenable,
  String initialLocation = AppRoutes.splash,
}) {
  final resolveOnboarding =
      getOnboardingStatus ?? () => OnboardingStatus.seen;

  return GoRouter(
    initialLocation: initialLocation,
    refreshListenable: refreshListenable,
    redirect: (context, state) => authRedirect(
      status: getAuthStatus(),
      onboardingStatus: resolveOnboarding(),
      location: state.matchedLocation,
    ),
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const _PlaceholderScreen('Splash'),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.signIn,
        builder: (context, state) => const _PlaceholderScreen('Sign In'),
      ),
      GoRoute(
        path: AppRoutes.signUp,
        builder: (context, state) => const _PlaceholderScreen('Sign Up'),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const _PlaceholderScreen('Home'),
      ),
    ],
  );
}

class _PlaceholderScreen extends StatelessWidget {
  const _PlaceholderScreen(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text(title)),
    );
  }
}
