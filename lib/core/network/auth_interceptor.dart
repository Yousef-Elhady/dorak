import 'package:dio/dio.dart';

import 'package:dorak/core/network/token_storage.dart';

typedef TokenRefresher = Future<({String accessToken, String? refreshToken})?>
    Function(String refreshToken);
typedef SessionExpiredCallback = Future<void> Function();

class AuthInterceptor extends QueuedInterceptorsWrapper {
  AuthInterceptor({
    required this._tokenStorage,
    required this._retryDio,
    this.onRefreshToken,
    this.onSessionExpired,
    this.refreshPath = '/auth/refresh',
  });

  static const String skipAuthKey = 'skipAuth';
  static const String _retriedKey = '_authRetried';

  final TokenStorage _tokenStorage;
  final Dio _retryDio;
  final String refreshPath;
  TokenRefresher? onRefreshToken;
  final SessionExpiredCallback? onSessionExpired;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.extra[skipAuthKey] != true) {
      final token = await _tokenStorage.getAccessToken();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final requestOptions = err.requestOptions;
    final canRefresh = err.response?.statusCode == 401 &&
        requestOptions.extra[skipAuthKey] != true &&
        requestOptions.extra[_retriedKey] != true &&
        requestOptions.path != refreshPath &&
        onRefreshToken != null;

    if (!canRefresh) {
      return handler.next(err);
    }

    final refreshToken = await _tokenStorage.getRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      await _expireSession();
      return handler.next(err);
    }

    try {
      final refreshed = await onRefreshToken!(refreshToken);
      if (refreshed == null || refreshed.accessToken.isEmpty) {
        await _expireSession();
        return handler.next(err);
      }

      await _tokenStorage.saveTokens(
        accessToken: refreshed.accessToken,
        refreshToken: refreshed.refreshToken,
      );

      final retryOptions = requestOptions.copyWith(
        headers: {
          ...requestOptions.headers,
          'Authorization': 'Bearer ${refreshed.accessToken}',
        },
        extra: {
          ...requestOptions.extra,
          _retriedKey: true,
        },
      );

      final response = await _retryDio.fetch<dynamic>(retryOptions);
      return handler.resolve(response);
    } catch (_) {
      await _expireSession();
      return handler.next(err);
    }
  }

  Future<void> _expireSession() async {
    await _tokenStorage.clearTokens();
    if (onSessionExpired != null) {
      await onSessionExpired!();
    }
  }
}
