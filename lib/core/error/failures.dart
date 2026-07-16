import "package:equatable/equatable.dart";

/// Base class for all domain-layer failures. Data sources throw exceptions;

abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = "Something went wrong on the server."]);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = "No internet connection."]);
}

class AuthFailure extends Failure {
  const AuthFailure([super.message = "Authentication failed."]);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = "Could not read local cache."]);
}

class AIServiceFailure extends Failure {
  const AIServiceFailure([super.message = "The AI assistant could not respond right now."]);
}