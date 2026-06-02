import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

import '../models/auth_user_model.dart';
import '../models/user_model.dart';

class AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSource(this.dio);

  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await dio.post(
      '/auth/register',
      data: {
        'name': name,
        'email': email,
        'password': password,
      },
    );
    final user = UserModel.fromJson(
      response.data['data'],
    );

    return user;
    // return UserModel.fromJson(
    //   response.data,
    // );
  }

  Future<AuthUserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await dio.post(
        '/auth/login',
        data: {
          'email': email,
          'password': password,
        },
      );
      return AuthUserModel.fromJson(
        response.data['data'],
      );


    } on DioException catch (e) {
      final message =
          e.response?.data['message'] ??
              'Login Failed';

      throw Exception(message);
    }
  }
}