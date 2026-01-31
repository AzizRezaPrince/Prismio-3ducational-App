import 'package:equatable/equatable.dart';

/// Base failure class for error handling
abstract class Failure extends Equatable {
  final String message;
  final String? code;
  final dynamic details;

  const Failure({required this.message, this.code, this.details});

  @override
  List<Object?> get props => [message, code, details];
}

/// Server-side failures
class ServerFailure extends Failure {
  const ServerFailure({
    super.message = 'Server error occurred. Please try again.',
    super.code,
    super.details,
  });
}

/// Network connection failures
class NetworkFailure extends Failure {
  const NetworkFailure({
    super.message = 'No internet connection. Please check your network.',
    super.code,
    super.details,
  });
}

/// Cache/local storage failures
class CacheFailure extends Failure {
  const CacheFailure({
    super.message = 'Failed to load cached data.',
    super.code,
    super.details,
  });
}

/// Authentication failures
class AuthFailure extends Failure {
  const AuthFailure({
    super.message = 'Authentication failed.',
    super.code,
    super.details,
  });

  factory AuthFailure.invalidCredentials() => const AuthFailure(
    message: 'Invalid email or password.',
    code: 'invalid-credentials',
  );

  factory AuthFailure.userNotFound() => const AuthFailure(
    message: 'No user found with this email.',
    code: 'user-not-found',
  );

  factory AuthFailure.emailAlreadyInUse() => const AuthFailure(
    message: 'An account already exists with this email.',
    code: 'email-already-in-use',
  );

  factory AuthFailure.weakPassword() => const AuthFailure(
    message: 'Password is too weak. Please use a stronger password.',
    code: 'weak-password',
  );

  factory AuthFailure.googleSignInFailed() => const AuthFailure(
    message: 'Google sign-in failed. Please try again.',
    code: 'google-sign-in-failed',
  );

  factory AuthFailure.unauthorized() => const AuthFailure(
    message: 'You are not authorized to perform this action.',
    code: 'unauthorized',
  );
}

/// Validation failures
class ValidationFailure extends Failure {
  const ValidationFailure({
    super.message = 'Validation failed.',
    super.code,
    super.details,
  });
}

/// Firebase Firestore failures
class FirestoreFailure extends Failure {
  const FirestoreFailure({
    super.message = 'Database error occurred.',
    super.code,
    super.details,
  });

  factory FirestoreFailure.documentNotFound() => const FirestoreFailure(
    message: 'Requested data not found.',
    code: 'not-found',
  );

  factory FirestoreFailure.permissionDenied() => const FirestoreFailure(
    message: 'You do not have permission to access this data.',
    code: 'permission-denied',
  );
}

/// Storage failures
class StorageFailure extends Failure {
  const StorageFailure({
    super.message = 'Storage error occurred.',
    super.code,
    super.details,
  });

  factory StorageFailure.uploadFailed() => const StorageFailure(
    message: 'Failed to upload file.',
    code: 'upload-failed',
  );

  factory StorageFailure.downloadFailed() => const StorageFailure(
    message: 'Failed to download file.',
    code: 'download-failed',
  );

  factory StorageFailure.fileNotFound() =>
      const StorageFailure(message: 'File not found.', code: 'file-not-found');
}

/// AI/Quiz generation failures
class AIFailure extends Failure {
  const AIFailure({
    super.message = 'AI service error occurred.',
    super.code,
    super.details,
  });

  factory AIFailure.generationFailed() => const AIFailure(
    message: 'Failed to generate quiz questions.',
    code: 'generation-failed',
  );

  factory AIFailure.quotaExceeded() => const AIFailure(
    message: 'AI service quota exceeded. Please try again later.',
    code: 'quota-exceeded',
  );
}

/// Resource not found failures
class NotFoundFailure extends Failure {
  const NotFoundFailure({
    super.message = 'Resource not found.',
    super.code = 'not-found',
    super.details,
  });
}

/// Unknown/unexpected failures
class UnknownFailure extends Failure {
  const UnknownFailure({
    super.message = 'An unexpected error occurred.',
    super.code,
    super.details,
  });
}
