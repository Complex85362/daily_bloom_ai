/// Data-layer exceptions. These are thrown by datasources (Firebase, REST
/// APIs, local storage)
class ServerException implements Exception {
  final String message;
  ServerException([this.message = "Server error"]);
}

class AuthException implements Exception {
  final String message;
  AuthException([this.message = "Auth error"]);
}

class CacheException implements Exception {
  final String message;
  CacheException([this.message = "Cache error"]);
}

class AIServiceException implements Exception {
  final String message;
  AIServiceException([this.message = "AI service error"]);
}