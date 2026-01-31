import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';

/// Mock implementation of AuthRepository for demo mode
class MockAuthRepository implements AuthRepository {
  late UserEntity? _currentUser;
  bool _isEmailVerified = true; // Demo mode: email is verified by default

  // Constructor: Auto-login for web demo
  MockAuthRepository() {
    // Initialize with demo user logged in for web testing
    _currentUser = _demoUserEntity;
  }

  // Demo user
  UserEntity get _demoUserEntity => UserEntity(
    id: 'demo-user-001',
    email: 'demo@prismio.com',
    displayName: 'Demo User',
    role: UserRole.student,
    createdAt: DateTime.now().subtract(const Duration(days: 30)),
    lastLoginAt: DateTime.now(),
    isEmailVerified: _isEmailVerified,
    progress: const UserProgress(
      lessonsCompleted: 5,
      quizzesTaken: 3,
      totalScore: 250,
      streak: 7,
      completedLessonIds: ['1', '2', '3', '4', '5'],
      bookmarkedLessonIds: ['1', '3'],
    ),
  );

  @override
  Future<Either<Failure, UserEntity?>> getCurrentUser() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return Right(_currentUser);
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithEmail({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = _demoUserEntity.copyWith(email: email);
    return Right(_currentUser!);
  }

  @override
  Future<Either<Failure, UserEntity>> signUpWithEmail({
    required String email,
    required String password,
    required String displayName,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = _demoUserEntity.copyWith(email: email, displayName: displayName);
    return Right(_currentUser!);
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithGoogle() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = _demoUserEntity;
    return Right(_currentUser!);
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _currentUser = null;
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> resetPassword(String email) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return const Right(null);
  }

  @override
  Future<Either<Failure, UserEntity>> updateProfile({
    String? displayName,
    String? photoUrl,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        displayName: displayName ?? _currentUser!.displayName,
        photoUrl: photoUrl ?? _currentUser!.photoUrl,
      );
    }
    return Right(_currentUser ?? _demoUserEntity);
  }

  @override
  Future<Either<Failure, void>> updateUserRole({
    required String userId,
    required UserRole role,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    if (_currentUser != null && _currentUser!.id == userId) {
      _currentUser = _currentUser!.copyWith(role: role);
    }
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> deleteAccount() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _currentUser = null;
    return const Right(null);
  }

  @override
  Stream<UserEntity?> get authStateChanges {
    return Stream.value(_currentUser);
  }

  @override
  Future<Either<Failure, bool>> isEmailRegistered(String email) async {
    await Future.delayed(const Duration(milliseconds: 200));
    // In demo mode, always return false (email not registered)
    return const Right(false);
  }

  @override
  Future<Either<Failure, void>> sendEmailVerification() async {
    await Future.delayed(const Duration(milliseconds: 300));
    // In demo mode, pretend to send verification email
    return const Right(null);
  }

  @override
  Future<Either<Failure, bool>> checkEmailVerification() async {
    await Future.delayed(const Duration(milliseconds: 200));
    // In demo mode, return true after "sending" verification
    _isEmailVerified = true;
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(isEmailVerified: true);
    }
    return const Right(true);
  }

  @override
  Future<Either<Failure, void>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    // In demo mode, always succeed
    return const Right(null);
  }

  @override
  Future<Either<Failure, UserEntity>> updateEmail({
    required String newEmail,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        email: newEmail,
        isEmailVerified: false,
      );
      _isEmailVerified = false;
    }
    return Right(_currentUser ?? _demoUserEntity);
  }

  @override
  Future<Either<Failure, void>> reauthenticate({
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    // In demo mode, always succeed
    return const Right(null);
  }
}
