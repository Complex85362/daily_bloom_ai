import "dart:async";
import "package:equatable/equatable.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../core/usecase/usecase.dart";
import "../../domain/entities/user_entity.dart";
import "../../domain/repositories/auth_repository.dart";
import "../../domain/usecases/get_current_user.dart";
import "../../domain/usecases/sign_in_with_google.dart";
import "../../domain/usecases/sign_out.dart";

part "auth_event.dart";
part "auth_state.dart";

/// Owns the single source of truth for "is someone signed in, and have they
/// finished onboarding". The root app widget listens to this to decide
/// whether to show Login -> Onboarding -> Chat.
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignInWithGoogle signInWithGoogle;
  final SignOut signOutUseCase;
  final GetCurrentUser getCurrentUser;
  final AuthRepository repository;

  StreamSubscription<UserEntity?>? _authSub;

  AuthBloc({
    required this.signInWithGoogle,
    required this.signOutUseCase,
    required this.getCurrentUser,
    required this.repository,
  }) : super(const AuthState.unknown()) {
    on<AuthCheckRequested>(_onCheckRequested);
    on<AuthGoogleSignInRequested>(_onGoogleSignIn);
    on<AuthSignOutRequested>(_onSignOut);
    on<AuthUserChanged>(_onUserChanged);

    _authSub = repository.authStateChanges.listen((user) => add(AuthUserChanged(user)));
  }

  Future<void> _onCheckRequested(AuthCheckRequested event, Emitter<AuthState> emit) async {
    emit(const AuthState.loading());
    final result = await getCurrentUser(const NoParams());
    result.fold(
          (failure) => emit(const AuthState.unauthenticated()),
          (user) => emit(user == null ? const AuthState.unauthenticated() : AuthState.fromUser(user)),
    );
  }

  Future<void> _onGoogleSignIn(AuthGoogleSignInRequested event, Emitter<AuthState> emit) async {
    emit(const AuthState.loading());
    final result = await signInWithGoogle(const NoParams());
    result.fold(
          (failure) => emit(AuthState.error(failure.message)),
          (user) => emit(AuthState.fromUser(user)),
    );
  }

  Future<void> _onSignOut(AuthSignOutRequested event, Emitter<AuthState> emit) async {
    await signOutUseCase(const NoParams());
    emit(const AuthState.unauthenticated());
  }

  void _onUserChanged(AuthUserChanged event, Emitter<AuthState> emit) {
    if (event.user == null) {
      emit(const AuthState.unauthenticated());
    } else {
      emit(AuthState.fromUser(event.user!));
    }
  }

  @override
  Future<void> close() {
    _authSub?.cancel();
    return super.close();
  }
}