class AuthUser {
  final int id;
  final String name;
  final String email;
  final String token;

  AuthUser({
    required this.id,
    required this.name,
    required this.email,
    required this.token,
  });
}