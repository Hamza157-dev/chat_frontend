import 'package:dio/dio.dart';
import 'package:chat_user/core/networking/error/api_error_type.dart';
import 'package:chat_user/core/networking/error/api_exception.dart';

class ErrorMapper {
  static String _serverMessage(Response? response, String fallback) {
    final data = response?.data;
    if (data is Map<String, dynamic>) {
      return data['message']?.toString() ?? fallback;
    }
    return fallback;
  }

  static ApiException fromDio(DioException error) {
    // Cancelled
    if (error.type == DioExceptionType.cancel) {
      return const ApiException(
        type: ApiErrorType.cancelled,
        message: 'Request cancelled',
      );
    }

    // Timeout
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      return const ApiException(
        type: ApiErrorType.timeout,
        message: 'Connection timeout',
      );
    }

    // No internet / socket
    if (error.type == DioExceptionType.connectionError) {
      return const ApiException(
        type: ApiErrorType.network,
        message: 'No internet connection',
      );
    }

    // Response errors
    final statusCode = error.response?.statusCode;

    if (statusCode != null) {
      switch (statusCode) {
        case 400:
          return ApiException(
            type: ApiErrorType.badRequest,
            message: _serverMessage(error.response, 'Bad request'),
            statusCode: statusCode,
            data: error.response?.data,
          );
        case 401:
          return ApiException(
            type: ApiErrorType.unauthorized,
            message: 'Unauthorized',
            statusCode: statusCode,
            data: error.response?.data,
          );
        case 403:
          return ApiException(
            type: ApiErrorType.forbidden,
            message: 'Forbidden',
            statusCode: statusCode,
            data: error.response?.data,
          );
        case 404:
          return ApiException(
            type: ApiErrorType.notFound,
            message: 'Not found',
            statusCode: statusCode,
            data: error.response?.data,
          );
        case 413:
          return ApiException(
            type: ApiErrorType.payloadTooLarge,
            message: _serverMessage(error.response, 'Message too long'),
            statusCode: statusCode,
            data: error.response?.data,
          );
        case 422:
          return ApiException(
            type: ApiErrorType.validation,
            message: 'Validation error',
            statusCode: statusCode,
            data: error.response?.data,
          );
        case 429:
          return ApiException(
            type: ApiErrorType.rateLimited,
            message: _serverMessage(
                error.response, 'Too many requests. Please try again later.'),
            statusCode: statusCode,
            data: error.response?.data,
          );
        default:
          if (statusCode >= 500) {
            return ApiException(
              type: ApiErrorType.server,
              message: 'Server error',
              statusCode: statusCode,
              data: error.response?.data,
            );
          }
      }
    }

    // Fallback
    return ApiException(
      type: ApiErrorType.unknown,
      message: error.message ?? 'Unexpected error',
      statusCode: statusCode,
      data: error.response?.data,
    );
  }
}
