import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;

  ApiException(this.message);

  @override
  String toString() => message;
}

ApiException handleDioError(
    DioException e,
    ) {
  switch (e.type) {

    case DioExceptionType.connectionError:
      return ApiException(
        'No internet/server unavailable',
      );

    case DioExceptionType.connectionTimeout:
      return ApiException(
        'Connection timeout',
      );

    case DioExceptionType.receiveTimeout:
      return ApiException(
        'Server took too long to respond',
      );

    default:
      return ApiException(
        e.response?.data['message'] ??
            'Unexpected error',
      );
  }
}