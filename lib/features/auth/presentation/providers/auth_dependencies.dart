import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../data/datasource/auth_remote_datasource.dart';
import '../../../../core/providers/network_provider.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/usecases/register_usecase.dart';
import 'auth_provider.dart' hide sessionManagerProvider;
import 'auth_state.dart';

final authRemoteDatasourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSource(
    ref.read(dioProvider),
  );
});


final authRepositoryProvider = Provider<AuthRepositoryImpl>((ref) {
  return AuthRepositoryImpl(
    ref.read(authRemoteDatasourceProvider),
  );
});

final registerUseCaseProvider = Provider<RegisterUseCase>((ref) {
  return RegisterUseCase(
    ref.read(authRepositoryProvider),
  );
});

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
      (ref) {
    return AuthNotifier(
      ref.read(registerUseCaseProvider),
      ref.read(loginUseCaseProvider),  ref.read(authLocalDatasourceProvider), ref.read(sessionManagerProvider),
    );
  },
);