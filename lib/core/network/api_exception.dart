import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  const ApiException(this.message, {this.statusCode});

  factory ApiException.fromDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const ApiException(
          'Connection timed out. Please check your internet and try again.',
        );
      case DioExceptionType.connectionError:
        return const ApiException(
          'No internet connection. Please check your network.',
        );
      case DioExceptionType.badCertificate:
        return const ApiException('Security certificate error.');
      case DioExceptionType.cancel:
        return const ApiException('Request was cancelled.');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final message = _extractMessage(error.response?.data, statusCode);
        return ApiException(message, statusCode: statusCode);
      case DioExceptionType.unknown:
        return const ApiException(
          'An unexpected error occurred. Please try again.',
        );
    }
  }

  static String _extractMessage(dynamic data, int? statusCode) {
    if (data is Map) {
      final msg = data['message'];
      if (msg is String && msg.trim().isNotEmpty) {
        return msg;
      }

      final errors = data['errors'];
      if (errors is List && errors.isNotEmpty) {
        final joined = errors
            .map((e) => e.toString().trim())
            .where((s) => s.isNotEmpty)
            .join('\n');
        if (joined.isNotEmpty) {
          return joined;
        }
      } else if (errors is Map && errors.isNotEmpty) {
        final messages = <String>[];
        for (final value in errors.values) {
          if (value is List) {
            for (final item in value) {
              final text = item.toString().trim();
              if (text.isNotEmpty) {
                messages.add(text);
              }
            }
          } else if (value != null) {
            final text = value.toString().trim();
            if (text.isNotEmpty) {
              messages.add(text);
            }
          }
        }
        if (messages.isNotEmpty) {
          return messages.join('\n');
        }
      }
    }

    return switch (statusCode) {
      400 => 'Bad request. Please check your input.',
      401 => 'Session expired. Please log in again.',
      403 => 'You do not have permission to perform this action.',
      404 => 'Requested resource was not found.',
      500 => 'Server error. Please try again later.',
      _ => 'Something went wrong (status: ${statusCode ?? 'unknown'}).',
    };
  }

  @override
  String toString() => message;
}
