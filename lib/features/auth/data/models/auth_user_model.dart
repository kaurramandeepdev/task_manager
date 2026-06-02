import '../../domain/entities/auth_user.dart';

class AuthUserModel extends AuthUser {
  AuthUserModel({
    required super.id,
    required super.name,
    required super.email,
    required super.token,
  });

  factory AuthUserModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return AuthUserModel(
      id: json['user']['id'],
      name: json['user']['name'],
      email: json['user']['email'],
      token: json['token'],
    );
  }
}