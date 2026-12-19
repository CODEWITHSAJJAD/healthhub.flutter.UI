import 'package:dio/dio.dart';

enum AppExceptionType {
  network,
  timeout,
  validation,
  unauthorized,
  forbidden,
  conflict,
  notFound,
  server,
  cancelled,
  unknown,
}

class AppException implements Exception {
  const AppException(
    this.message, {
    this.type = AppExceptionType.unknown,
    this.fieldErrors = const {},
  });

  final String message;
  final AppExceptionType type;
  final Map<String, String> fieldErrors;

  bool get isUnauthorized => type == AppExceptionType.unauthorized;

  factory AppException.fromDio(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const AppException(
          'The server took too long. Please try again.',
          type: AppExceptionType.timeout,
        );
      case DioExceptionType.connectionError:
        return const AppException(
          'Check your internet connection and try again.',
          type: AppExceptionType.network,
        );
      case DioExceptionType.cancel:
        return const AppException(
          'The request was cancelled.',
          type: AppExceptionType.cancelled,
        );
      case DioExceptionType.badCertificate:
        return const AppException(
          'The secure connection could not be verified.',
          type: AppExceptionType.network,
        );
      case DioExceptionType.badResponse:
        return _fromResponse(error.response);
      case DioExceptionType.unknown:
        return const AppException(
          'Something went wrong. Please try again.',
          type: AppExceptionType.unknown,
        );
    }
  }

  static AppException _fromResponse(Response<dynamic>? response) {
    final status = response?.statusCode ?? 0;
    final data = response?.data;
    var message = 'Something went wrong. Please try again.';
    final fieldErrors = <String, String>{};

    if (data is Map<String, dynamic>) {
      final rawMessage = data['message'] ?? data['error'];
      if (rawMessage is String && rawMessage.trim().isNotEmpty) {
        message = rawMessage;
      }

      final rawErrors = data['errors'] ?? data['field_errors'];
      if (rawErrors is Map) {
        for (final entry in rawErrors.entries) {
          final value = entry.value;
          if (value is String) {
            fieldErrors[entry.key.toString()] = value;
          } else if (value is List && value.isNotEmpty) {
            fieldErrors[entry.key.toString()] = value.first.toString();
          }
        }
      }
    }

    switch (status) {
      case 400:
      case 422:
        return AppException(
          message,
          type: AppExceptionType.validation,
          fieldErrors: fieldErrors,
        );
      case 401:
        return AppException(
          message == 'Something went wrong. Please try again.'
              ? 'Session expired. Please login again.'
              : message,
          type: AppExceptionType.unauthorized,
          fieldErrors: fieldErrors,
        );
      case 403:
        return AppException(
          message == 'Something went wrong. Please try again.'
              ? 'You do not have access to this action.'
              : message,
          type: AppExceptionType.forbidden,
          fieldErrors: fieldErrors,
        );
      case 404:
        return AppException(
          message == 'Something went wrong. Please try again.'
              ? 'The requested record was not found.'
              : message,
          type: AppExceptionType.notFound,
          fieldErrors: fieldErrors,
        );
      case 409:
        return AppException(
          message,
          type: AppExceptionType.conflict,
          fieldErrors: fieldErrors,
        );
      default:
        return AppException(
          status >= 500 ? 'Server error. Please try later.' : message,
          type: status >= 500
              ? AppExceptionType.server
              : AppExceptionType.unknown,
          fieldErrors: fieldErrors,
        );
    }
  }

  @override
  String toString() => 'AppException($type, $message)';
}
