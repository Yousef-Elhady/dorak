import 'package:dorak/features/auth/domain/entities/app_user.dart';

class LoginRequest {
  const LoginRequest({
    required this.identifier,
    required this.password,
  });

  /// Email address or phone number.
  final String identifier;
  final String password;

  Map<String, dynamic> toJson() => {
        'identifier': identifier,
        'password': password,
      };
}

class RegisterRequest {
  const RegisterRequest({
    required this.name,
    required this.identifier,
    required this.password,
    this.email,
    this.phone,
  });

  final String name;

  /// Primary login identifier (email address or phone number).
  final String identifier;
  final String password;
  final String? email;
  final String? phone;

  Map<String, dynamic> toJson() => {
        'name': name,
        'identifier': identifier,
        'password': password,
        if (email != null) 'email': email,
        if (phone != null) 'phone': phone,
      };
}

class RefreshTokenRequest {
  const RefreshTokenRequest({required this.refreshToken});

  final String refreshToken;

  Map<String, dynamic> toJson() => {'refresh_token': refreshToken};
}

class AuthTokensDto {
  const AuthTokensDto({
    required this.accessToken,
    this.refreshToken,
    this.tokenType = 'Bearer',
    this.expiresIn,
  });

  final String accessToken;
  final String? refreshToken;
  final String tokenType;
  final int? expiresIn;

  factory AuthTokensDto.fromJson(Map<String, dynamic> json) {
    final expiresRaw = json['expires_in'] ?? json['expiresIn'];
    return AuthTokensDto(
      accessToken: (json['access_token'] ??
              json['accessToken'] ??
              json['token'] ??
              '')
          .toString(),
      refreshToken: (json['refresh_token'] ?? json['refreshToken'])?.toString(),
      tokenType:
          (json['token_type'] ?? json['tokenType'] ?? 'Bearer').toString(),
      expiresIn: expiresRaw is int
          ? expiresRaw
          : int.tryParse(expiresRaw?.toString() ?? ''),
    );
  }

  Map<String, dynamic> toJson() => {
        'access_token': accessToken,
        if (refreshToken != null) 'refresh_token': refreshToken,
        'token_type': tokenType,
        if (expiresIn != null) 'expires_in': expiresIn,
      };

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AuthTokensDto &&
        other.accessToken == accessToken &&
        other.refreshToken == refreshToken &&
        other.tokenType == tokenType &&
        other.expiresIn == expiresIn;
  }

  @override
  int get hashCode =>
      Object.hash(accessToken, refreshToken, tokenType, expiresIn);
}

class AuthResponseDto {
  const AuthResponseDto({
    required this.user,
    required this.tokens,
  });

  final AppUser user;
  final AuthTokensDto tokens;

  /// Supports both nested (`{ "user": {...}, "tokens": {...} }`) and flat
  /// (`{ "user": {...}, "access_token": "...", "refresh_token": "..." }`)
  /// backend response shapes.
  factory AuthResponseDto.fromJson(Map<String, dynamic> json) {
    final userJson = json['user'];
    if (userJson is! Map<String, dynamic>) {
      throw const FormatException(
        'Missing or invalid "user" object in response.',
      );
    }

    final tokensJson = json['tokens'] is Map<String, dynamic>
        ? json['tokens'] as Map<String, dynamic>
        : json;

    return AuthResponseDto(
      user: AppUser.fromJson(userJson),
      tokens: AuthTokensDto.fromJson(tokensJson),
    );
  }

  Map<String, dynamic> toJson() => {
        'user': user.toJson(),
        'tokens': tokens.toJson(),
      };

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AuthResponseDto &&
        other.user == user &&
        other.tokens == tokens;
  }

  @override
  int get hashCode => Object.hash(user, tokens);
}
