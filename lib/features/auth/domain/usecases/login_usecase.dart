import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';
import 'login_parms.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<AuthUser> call(
      LoginParams params,
      ) {
    return repository.login(
      params.email,
      params.password,
    );
  }
}
