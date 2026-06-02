import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:task_manager/features/auth/presentation/providers/session_manager.dart';

import '../../data/datasource/auth_local_datasource.dart';
import '../../data/models/session_model.dart';
import '../../domain/usecases/login_parms.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_params.dart';
import '../../domain/usecases/register_usecase.dart';
import 'auth_dependencies.dart';
import 'auth_state.dart';

class AuthNotifier extends StateNotifier<AuthState> {
  final RegisterUseCase registerUseCase;
  final LoginUseCase loginUseCase;

  final AuthLocalDataSource authLocalDataSource;
  final SessionManager sessionManager;

  AuthNotifier(this.registerUseCase,this.loginUseCase,this.authLocalDataSource,this.sessionManager)
      : super(const AuthState());

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      state = state.copyWith(
        isLoading: true,
        error: null,
      );

      await registerUseCase(
        RegisterParams(
          name: name,
          email: email,
          password: password,
        ),
      );

      state = state.copyWith(
        isLoading: false,
        isSuccess: true,
      );
    }  on DioException catch (e) {
      debugPrint("register UseCase error: $e",);
      final message =
          e.response?.data['message'] ??
              'Something went wrong';
      state = state.copyWith(
        isLoading: false,
        isSuccess: false,
        error: message,
      );
      throw Exception(message);
    }catch (e) {
      // if (kDebugMode) {

      debugPrint(
          "isSuccess = ${state.isSuccess}"
      );
      debugPrint(
          "error = ${state.error}"
      );
        debugPrint("register UseCase error: $e",);
      // }
      state = state.copyWith(
        isLoading: false,
        isSuccess: false,
        error: e.toString(),
      );
    }
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    try {

      state = state.copyWith(
        isLoading: true,
        error: null,
      );

      final user =
      await loginUseCase(
        LoginParams(
          email: email,
          password: password,
        ),
      );

      await authLocalDataSource.saveToken(user.token);

      await sessionManager.saveUser(
        SessionUser(
          id: user.id,
          name: user.name,
          email: user.email,
          token: user.token,
        ),
      );

      state = state.copyWith(
        isLoading: false,
        isSuccess: true,
        user: user,
      );

    } catch (e) {
      debugPrint("login error: $e",);
      state = state.copyWith(
        isLoading: false,
        isSuccess: false,
        error: e.toString(),
      );

    }
  }
}

final authLocalDatasourceProvider = Provider<AuthLocalDataSource>((ref) {
  return AuthLocalDataSource();
});

final registerUseCaseProvider = Provider<RegisterUseCase>((ref) {
  return RegisterUseCase(
    ref.read(authRepositoryProvider),
  );
});

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  return LoginUseCase(
    ref.read(authRepositoryProvider),
  );
});

final sessionManagerProvider = Provider<SessionManager>((ref) {
  return SessionManager();
});

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
      (ref) {
    return AuthNotifier(
      ref.read(registerUseCaseProvider),
      ref.read(loginUseCaseProvider),
      ref.read(authLocalDatasourceProvider),
      ref.read(sessionManagerProvider),
    );
  },
);

