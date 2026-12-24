import 'package:dorak/core/errors/exceptions.dart';
import 'package:dorak/core/network/api_client.dart';
import 'package:dorak/core/network/token_storage.dart';
import 'package:dorak/features/auth/data/models/auth_dtos.dart';
import 'package:dorak/features/auth/domain/auth_repository.dart';
import 'package:dorak/features/auth/domain/entities/app_user.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required this._apiClient,
    required this._tokenStorage,
  }) {
    _apiClient.onRefreshToken = (refreshToken) async {
      final tokens = await _refreshTokens(refreshToken);
      return (
        accessToken: tokens.accessToken,
        refreshToken: tokens.refreshToken,
      );
    };
  }

  static const String loginPath = '/auth/login';
  static const String registerPath = '/auth/register';
  static const String refreshPath = '/auth/refresh';
  static const String profilePath = '/auth/profile';

  final ApiClient _apiClient;
  final TokenStorage _tokenStorage;

  @override
  Future<AppUser> login({
    required String identifier,
    required String password,
  }) async {
    final response = await _apiClient.post<dynamic>(
      loginPath,
      data: LoginRequest(identifier: identifier, password: password).toJson(),
      skipAuth: true,
    );
    final auth = AuthResponseDto.fromJson(_unwrapMap(response.data));
    await _tokenStorage.saveTokens(
      accessToken: auth.tokens.accessToken,
      refreshToken: auth.tokens.refreshToken,
    );
    return auth.user;
  }

  @override
  Future<AppUser> register({
    required String name,
    required String identifier,
    required String password,
    String? email,
    String? phone,
  }) async {
    final response = await _apiClient.post<dynamic>(
      registerPath,
      data: RegisterRequest(
        name: name,
        identifier: identifier,
        password: password,
        email: email,
        phone: phone,
      ).toJson(),
      skipAuth: true,
    );
    final auth = AuthResponseDto.fromJson(_unwrapMap(response.data));
    await _tokenStorage.saveTokens(
      accessToken: auth.tokens.accessToken,
      refreshToken: auth.tokens.refreshToken,
    );
    return auth.user;
  }

  @override
  Future<void> refreshSession() async {
    final refreshToken = await _tokenStorage.getRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      throw const UnauthorizedException('No refresh token available.');
    }

    final tokens = await _refreshTokens(refreshToken);
    await _tokenStorage.saveTokens(
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken,
    );
  }

  @override
  Future<AppUser> getProfile() async {
    final response = await _apiClient.get<dynamic>(profilePath);
    final payload = _unwrapMap(response.data);
    final userJson = payload['user'] is Map<String, dynamic>
        ? payload['user'] as Map<String, dynamic>
        : payload;
    return AppUser.fromJson(userJson);
  }

  @override
  Future<void> logout() => _tokenStorage.clearTokens();

  @override
  Future<bool> hasActiveSession() async {
    final token = await _tokenStorage.getAccessToken();
    return token != null && token.isNotEmpty;
  }

  Future<AuthTokensDto> _refreshTokens(String refreshToken) async {
    final response = await _apiClient.post<dynamic>(
      refreshPath,
      data: RefreshTokenRequest(refreshToken: refreshToken).toJson(),
      skipAuth: true,
    );
    final payload = _unwrapMap(response.data);
    final tokensJson = payload['tokens'] is Map<String, dynamic>
        ? payload['tokens'] as Map<String, dynamic>
        : payload;
    return AuthTokensDto.fromJson(tokensJson);
  }

  Map<String, dynamic> _unwrapMap(Object? raw) {
    if (raw is! Map<String, dynamic>) {
      throw const ServerException('Unexpected response format from server.');
    }
    final data = raw['data'];
    return data is Map<String, dynamic> ? data : raw;
  }
}
