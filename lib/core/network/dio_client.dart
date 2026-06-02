import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

import '../../features/auth/presentation/providers/session_manager.dart';
import '../constants/api_constants.dart';

class DioClient {
  static Dio create(
      SessionManager sessionManager,
      ) {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout:
        const Duration(seconds: 10),
        receiveTimeout:
        const Duration(seconds: 10),
      ),
    );

    dio.interceptors.add(
      AuthInterceptor(sessionManager),
    );

    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
      ),
    );

    return dio;
  }
}


class AuthInterceptor extends Interceptor {
  final SessionManager sessionManager;

  AuthInterceptor(this.sessionManager);

  @override
  Future<void> onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {

    final user =
    await sessionManager.getUser();


    debugPrint(
      'AuthInterceptor TOKEN = ${user?.token}',
    );
    if (user != null) {
      options.headers['Authorization'] =
      'Bearer ${user.token}';
    }

    handler.next(options);
  }
}