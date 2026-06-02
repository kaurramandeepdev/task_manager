import '../../domain/entities/auth_user.dart';

class AuthState {
  final bool isLoading;
  final String? error;
  final bool isSuccess;
  final AuthUser? user;

  const AuthState({
    this.isLoading = false,
    this.error,
    this.isSuccess = false,
    this.user,
  });

  AuthState copyWith({
    bool? isLoading,
    bool? isSuccess,
    String? error,
    AuthUser? user,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      error: error,
      user: user ?? this.user,
    );
  }
}