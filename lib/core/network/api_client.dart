import 'package:dio/dio.dart';

import 'package:dorak/core/network/auth_interceptor.dart';
import 'package:dorak/core/network/dio_error_mapper.dart';
import 'package:dorak/core/network/token_storage.dart';

export 'package:dorak/core/network/auth_interceptor.dart'
    show SessionExpiredCallback, TokenRefresher;

class ApiClient {
  ApiClient({
    required String baseUrl,
    TokenStorage? tokenStorage,
    TokenRefresher? onRefreshToken,
    SessionExpiredCallback? onSessionExpired,
    this._errorMapper = const DioErrorMapper(),
    Duration timeout = const Duration(seconds: 15),
    Dio? dio,
  })  : _tokenStorage = tokenStorage ?? SecureTokenStorage(),
        _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: baseUrl,
                connectTimeout: timeout,
                receiveTimeout: timeout,
                sendTimeout: timeout,
                headers: const {
                  'Accept': 'application/json',
                  'Content-Type': 'application/json',
                },
              ),
            ) {
    _publicDio = Dio(_dio.options)
      ..httpClientAdapter = _dio.httpClientAdapter;
    _authInterceptor = AuthInterceptor(
      tokenStorage: _tokenStorage,
      retryDio: _dio,
      onRefreshToken: onRefreshToken,
      onSessionExpired: onSessionExpired,
    );
    _dio.interceptors.add(_authInterceptor);
  }

  final Dio _dio;
  late final Dio _publicDio;
  final TokenStorage _tokenStorage;
  final DioErrorMapper _errorMapper;
  late final AuthInterceptor _authInterceptor;

  Dio get dio => _dio;
  TokenStorage get tokenStorage => _tokenStorage;

  TokenRefresher? get onRefreshToken => _authInterceptor.onRefreshToken;
  set onRefreshToken(TokenRefresher? refresher) {
    _authInterceptor.onRefreshToken = refresher;
  }

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    bool skipAuth = false,
    CancelToken? cancelToken,
  }) =>
      _request<T>(
        'GET',
        path,
        queryParameters: queryParameters,
        options: options,
        skipAuth: skipAuth,
        cancelToken: cancelToken,
      );

  Future<Response<T>> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    bool skipAuth = false,
    CancelToken? cancelToken,
  }) =>
      _request<T>(
        'POST',
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        skipAuth: skipAuth,
        cancelToken: cancelToken,
      );

  Future<Response<T>> put<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    bool skipAuth = false,
    CancelToken? cancelToken,
  }) =>
      _request<T>(
        'PUT',
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        skipAuth: skipAuth,
        cancelToken: cancelToken,
      );

  Future<Response<T>> patch<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    bool skipAuth = false,
    CancelToken? cancelToken,
  }) =>
      _request<T>(
        'PATCH',
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        skipAuth: skipAuth,
        cancelToken: cancelToken,
      );

  Future<Response<T>> delete<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    bool skipAuth = false,
    CancelToken? cancelToken,
  }) =>
      _request<T>(
        'DELETE',
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        skipAuth: skipAuth,
        cancelToken: cancelToken,
      );

  Future<Response<T>> _request<T>(
    String method,
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    required bool skipAuth,
    CancelToken? cancelToken,
  }) async {
    final client = skipAuth
        ? (_publicDio..httpClientAdapter = _dio.httpClientAdapter)
        : _dio;
    final mergedOptions = (options ?? Options()).copyWith(
      method: method,
      extra: {
        ...?options?.extra,
        if (skipAuth) AuthInterceptor.skipAuthKey: true,
      },
    );

    try {
      return await client.request<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: mergedOptions,
        cancelToken: cancelToken,
      );
    } on DioException catch (error) {
      throw _errorMapper.map(error);
    }
  }
}
