import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String signIn = '/sign-in';
  static const String signUp = '/sign-up';
  static const String home = '/home';

  static const Set<String> public = {signIn, signUp};
}

enum AuthStatus { unknown, authenticated, unauthenticated }

String? authRedirect({
  required AuthStatus status,
  required String location,
}) {
  final isSplash = location == AppRoutes.splash;
  final isPublic = AppRoutes.public.contains(location);

  return switch (status) {
    AuthStatus.unknown => isSplash ? null : AppRoutes.splash,
    AuthStatus.unauthenticated => isPublic ? null : AppRoutes.signIn,
    AuthStatus.authenticated => (isSplash || isPublic) ? AppRoutes.home : null,
  };
}

GoRouter createAppRouter({
  required AuthStatus Function() getAuthStatus,
  Listenable? refreshListenable,
  String initialLocation = AppRoutes.splash,
}) {
  return GoRouter(
    initialLocation: initialLocation,
    refreshListenable: refreshListenable,
    redirect: (context, state) => authRedirect(
      status: getAuthStatus(),
      location: state.matchedLocation,
    ),
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const _PlaceholderScreen('Splash'),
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
