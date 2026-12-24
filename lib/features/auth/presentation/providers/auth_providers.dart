import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:dorak/core/config/app_config.dart';
import 'package:dorak/core/network/api_client.dart';
import 'package:dorak/core/network/token_storage.dart';
import 'package:dorak/core/router/app_router.dart';
import 'package:dorak/features/auth/data/auth_repository_impl.dart';
import 'package:dorak/features/auth/domain/auth_repository.dart';

final tokenStorageProvider = Provider<TokenStorage>(
  (ref) => SecureTokenStorage(),
);

final authStatusListenableProvider = Provider<ValueNotifier<AuthStatus>>((ref) {
  final notifier = ValueNotifier<AuthStatus>(AuthStatus.unauthenticated);
  ref.onDispose(notifier.dispose);
  return notifier;
});

final apiClientProvider = Provider<ApiClient>((ref) {
  final config = ref.watch(appConfigProvider);
  final tokenStorage = ref.watch(tokenStorageProvider);
  final authStatus = ref.watch(authStatusListenableProvider);

  return ApiClient(
    baseUrl: config.apiBaseUrl,
    tokenStorage: tokenStorage,
    onSessionExpired: () async {
      authStatus.value = AuthStatus.unauthenticated;
    },
  );
});

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(
    apiClient: ref.watch(apiClientProvider),
    tokenStorage: ref.watch(tokenStorageProvider),
  ),
);

final appRouterProvider = Provider<GoRouter>((ref) {
  final authStatus = ref.watch(authStatusListenableProvider);
  final router = createAppRouter(
    getAuthStatus: () => authStatus.value,
    refreshListenable: authStatus,
  );
  ref.onDispose(router.dispose);
  return router;
});
