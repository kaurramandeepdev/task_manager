import '../entities/user.dart';
import '../repositories/auth_repository.dart';
import 'register_params.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<User> call(RegisterParams params) {
    return repository.register(
      params.name,
      params.email,
      params.password,
    );
  }
}