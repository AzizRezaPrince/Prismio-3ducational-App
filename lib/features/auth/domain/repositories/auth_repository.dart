import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';

/// Auth repository interface
abstract class AuthRepository {
  /// Get current authenticated user
  Future<Either<Failure, UserEntity?>> getCurrentUser();

  /// Sign in with email and password
  Future<Either<Failure, UserEntity>> signInWithEmail({
    required String email,
    required String password,
  });

  /// Sign up with email and password
  Future<Either<Failure, UserEntity>> signUpWithEmail({
    required String email,
    required String password,
    required String displayName,
  });

  /// Sign in with Google
  Future<Either<Failure, UserEntity>> signInWithGoogle();

  /// Sign out
  Future<Either<Failure, void>> signOut();

  /// Reset password
  Future<Either<Failure, void>> resetPassword(String email);

  /// Update user profile
  Future<Either<Failure, UserEntity>> updateProfile({
    String? displayName,
    String? photoUrl,
  });

  /// Update user role (admin only)
  Future<Either<Failure, void>> updateUserRole({
    required String userId,
    required UserRole role,
  });

  /// Delete account
  Future<Either<Failure, void>> deleteAccount();

  /// Stream of auth state changes
  Stream<UserEntity?> get authStateChanges;

  /// Check if email is already registered
  Future<Either<Failure, bool>> isEmailRegistered(String email);

  /// Send email verification
  Future<Either<Failure, void>> sendEmailVerification();

  /// Check email verification status
  Future<Either<Failure, bool>> checkEmailVerification();

  /// Change password
  Future<Either<Failure, void>> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  /// Update email address
  Future<Either<Failure, UserEntity>> updateEmail({
    required String newEmail,
    required String password,
  });

  /// Re-authenticate user (for sensitive operations)
  Future<Either<Failure, void>> reauthenticate({required String password});
}
