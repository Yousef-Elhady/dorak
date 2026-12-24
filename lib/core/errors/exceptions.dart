class AppException implements Exception {
  const AppException(
    this.message, {
    this.statusCode,
    this.code,
    this.originalError,
  });

  final String message;
  final int? statusCode;
  final String? code;
  final Object? originalError;

  @override
  String toString() =>
      '$runtimeType(statusCode: $statusCode, code: $code, message: $message)';
}

class NetworkException extends AppException {
  const NetworkException(
    super.message, {
    super.code,
    super.originalError,
  });
}

class UnauthorizedException extends AppException {
  const UnauthorizedException(
    super.message, {
    super.statusCode = 401,
    super.code,
    super.originalError,
  });
}

class ServerException extends AppException {
  const ServerException(
    super.message, {
    super.statusCode,
    super.code,
    this.errors,
    super.originalError,
  });

  final Map<String, dynamic>? errors;
}
