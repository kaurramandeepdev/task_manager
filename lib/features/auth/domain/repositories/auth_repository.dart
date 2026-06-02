import '../entities/auth_user.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> register(
      String name,
      String email,
      String password,
      );

  Future<AuthUser> login(
      String email,
      String password,
      );
}