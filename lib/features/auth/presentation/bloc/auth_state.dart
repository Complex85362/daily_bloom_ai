part of "auth_bloc.dart";

enum AuthStatus { unknown, authenticatedNeedsOnboarding, authenticated, unauthenticated, loading, error }

class AuthState extends Equatable {
  final AuthStatus status;
  final UserEntity? user;
  final String? errorMessage;

  const AuthState._({required this.status, this.user, this.errorMessage});

  const AuthState.unknown() : this._(status: AuthStatus.unknown);
  const AuthState.loading() : this._(status: AuthStatus.loading);
  const AuthState.unauthenticated() : this._(status: AuthStatus.unauthenticated);
  const AuthState.error(String message) : this._(status: AuthStatus.error, errorMessage: message);

  factory AuthState.fromUser(UserEntity user) {
    return AuthState._(
      status: user.hasCompletedOnboarding ? AuthStatus.authenticated : AuthStatus.authenticatedNeedsOnboarding,
      user: user,
    );
  }

  @override
  List<Object?> get props => [status, user, errorMessage];
}