import 'package:dio/dio.dart';

import 'package:dorak/core/errors/exceptions.dart';

class DioErrorMapper {
  const DioErrorMapper();

  AppException map(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return NetworkException(
          'Request timed out. Please try again.',
          code: 'TIMEOUT',
          originalError: error,
        );
      case DioExceptionType.connectionError:
        return NetworkException(
          'Unable to connect to the server. Check your internet connection.',
          code: 'CONNECTION_ERROR',
          originalError: error,
        );
      case DioExceptionType.cancel:
        return NetworkException(
          'Request was cancelled.',
          code: 'CANCELLED',
          originalError: error,
        );
      case DioExceptionType.badResponse:
        return _mapBadResponse(error);
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        return NetworkException(
          error.message ?? 'An unexpected network error occurred.',
          code: 'UNKNOWN',
          originalError: error,
        );
    }
  }

  AppException _mapBadResponse(DioException error) {
    final statusCode = error.response?.statusCode;
    final data = error.response?.data;
    final message = _extractMessage(data) ??
        error.message ??
        'Server returned an error.';
    final code =
        data is Map<String, dynamic> ? data['code']?.toString() : null;
    final errors = data is Map<String, dynamic> &&
            data['errors'] is Map<String, dynamic>
        ? data['errors'] as Map<String, dynamic>
        : null;

    if (statusCode == 401) {
      return UnauthorizedException(
        message,
        statusCode: statusCode,
        code: code,
        originalError: error,
      );
    }

    return ServerException(
      message,
      statusCode: statusCode,
      code: code,
      errors: errors,
      originalError: error,
    );
  }

  String? _extractMessage(Object? data) {
    if (data is Map<String, dynamic>) {
      final raw = data['message'] ?? data['error'] ?? data['detail'];
      if (raw is String && raw.isNotEmpty) {
        return raw;
      }
    } else if (data is String && data.isNotEmpty) {
      return data;
    }
    return null;
  }
}
