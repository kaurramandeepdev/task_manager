import '../../domain/entities/auth_user.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasource/auth_remote_datasource.dart';

class AuthRepositoryImpl
    implements AuthRepository {
  final AuthRemoteDataSource datasource;

  AuthRepositoryImpl(this.datasource);

  @override
  Future<User> register(
      String name,
      String email,
      String password,
      ) {
    return datasource.register(
      name: name,
      email: email,
      password: password,
    );
  }

  @override
  Future<AuthUser> login(
      String email,
      String password,
      ) {
    return datasource.login(
      email: email,
      password: password,
    );
  }
}