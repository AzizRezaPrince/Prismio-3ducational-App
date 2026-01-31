/// Base exception class for app exceptions
abstract class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic details;

  const AppException({required this.message, this.code, this.details});

  @override
  String toString() => 'AppException: $message (code: $code)';
}

/// Server-related exceptions
class ServerException extends AppException {
  const ServerException({
    super.message = 'Server error occurred',
    super.code,
    super.details,
  });
}

/// Network-related exceptions
class NetworkException extends AppException {
  const NetworkException({
    super.message = 'No internet connection',
    super.code,
    super.details,
  });
}

/// Cache-related exceptions
class CacheException extends AppException {
  const CacheException({
    super.message = 'Cache error occurred',
    super.code,
    super.details,
  });
}

/// Authentication exceptions
class AuthException extends AppException {
  const AuthException({
    super.message = 'Authentication error',
    super.code,
    super.details,
  });
}

/// Firestore exceptions
class FirestoreException extends AppException {
  const FirestoreException({
    super.message = 'Database error',
    super.code,
    super.details,
  });
}

/// Storage exceptions
class StorageException extends AppException {
  const StorageException({
    super.message = 'Storage error',
    super.code,
    super.details,
  });
}

/// AI service exceptions
class AIException extends AppException {
  const AIException({
    super.message = 'AI service error',
    super.code,
    super.details,
  });
}
