import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';

/// Implementation of AuthRepository using Firebase
class AuthRepositoryImpl implements AuthRepository {
  final firebase.FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;
  final GoogleSignIn _googleSignIn;
  final NetworkInfo _networkInfo;

  AuthRepositoryImpl({
    required firebase.FirebaseAuth firebaseAuth,
    required FirebaseFirestore firestore,
    required GoogleSignIn googleSignIn,
    required NetworkInfo networkInfo,
  }) : _firebaseAuth = firebaseAuth,
       _firestore = firestore,
       _googleSignIn = googleSignIn,
       _networkInfo = networkInfo;

  CollectionReference get _usersCollection =>
      _firestore.collection(AppConstants.usersCollection);

  @override
  Future<Either<Failure, UserEntity?>> getCurrentUser() async {
    try {
      final firebaseUser = _firebaseAuth.currentUser;
      if (firebaseUser == null) {
        return const Right(null);
      }

      final userDoc = await _usersCollection.doc(firebaseUser.uid).get();
      if (!userDoc.exists) {
        return const Right(null);
      }

      return Right(UserModel.fromFirestore(userDoc));
    } on firebase.FirebaseAuthException catch (e) {
      return Left(
        AuthFailure(message: e.message ?? 'Auth error', code: e.code),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) {
        return Left(AuthFailure.invalidCredentials());
      }

      // Update last login
      await _usersCollection.doc(credential.user!.uid).update({
        'lastLoginAt': FieldValue.serverTimestamp(),
      });

      final userDoc = await _usersCollection.doc(credential.user!.uid).get();
      return Right(UserModel.fromFirestore(userDoc));
    } on firebase.FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          return Left(AuthFailure.userNotFound());
        case 'wrong-password':
          return Left(AuthFailure.invalidCredentials());
        default:
          return Left(
            AuthFailure(message: e.message ?? 'Auth error', code: e.code),
          );
      }
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signUpWithEmail({
    required String email,
    required String password,
    required String displayName,
  }) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) {
        return const Left(AuthFailure(message: 'Failed to create account'));
      }

      // Update display name
      await credential.user!.updateDisplayName(displayName);

      // Create user document
      final user = UserModel(
        id: credential.user!.uid,
        email: email,
        displayName: displayName,
        role: UserRole.student,
        subscriptionStatus: SubscriptionStatus.free,
        createdAt: DateTime.now(),
        lastLoginAt: DateTime.now(),
        progress: const UserProgressModel(),
      );

      await _usersCollection.doc(credential.user!.uid).set(user.toMap());

      return Right(user);
    } on firebase.FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          return Left(AuthFailure.emailAlreadyInUse());
        case 'weak-password':
          return Left(AuthFailure.weakPassword());
        default:
          return Left(
            AuthFailure(message: e.message ?? 'Auth error', code: e.code),
          );
      }
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithGoogle() async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        return Left(AuthFailure.googleSignInFailed());
      }

      final googleAuth = await googleUser.authentication;
      final credential = firebase.GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _firebaseAuth.signInWithCredential(
        credential,
      );

      if (userCredential.user == null) {
        return Left(AuthFailure.googleSignInFailed());
      }

      // Check if user exists
      final userDoc = await _usersCollection
          .doc(userCredential.user!.uid)
          .get();

      if (!userDoc.exists) {
        // Create new user
        final user = UserModel(
          id: userCredential.user!.uid,
          email: userCredential.user!.email ?? '',
          displayName: userCredential.user!.displayName ?? 'User',
          photoUrl: userCredential.user!.photoURL,
          role: UserRole.student,
          subscriptionStatus: SubscriptionStatus.free,
          createdAt: DateTime.now(),
          lastLoginAt: DateTime.now(),
          progress: const UserProgressModel(),
        );

        await _usersCollection.doc(userCredential.user!.uid).set(user.toMap());
        return Right(user);
      } else {
        // Update last login
        await _usersCollection.doc(userCredential.user!.uid).update({
          'lastLoginAt': FieldValue.serverTimestamp(),
        });
        return Right(UserModel.fromFirestore(userDoc));
      }
    } on firebase.FirebaseAuthException catch (e) {
      return Left(
        AuthFailure(message: e.message ?? 'Auth error', code: e.code),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await Future.wait([_firebaseAuth.signOut(), _googleSignIn.signOut()]);
      return const Right(null);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> resetPassword(String email) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return const Right(null);
    } on firebase.FirebaseAuthException catch (e) {
      return Left(
        AuthFailure(message: e.message ?? 'Auth error', code: e.code),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> updateProfile({
    String? displayName,
    String? photoUrl,
  }) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        return Left(AuthFailure.unauthorized());
      }

      final updates = <String, dynamic>{};
      if (displayName != null) {
        updates['displayName'] = displayName;
        await user.updateDisplayName(displayName);
      }
      if (photoUrl != null) {
        updates['photoUrl'] = photoUrl;
        await user.updatePhotoURL(photoUrl);
      }

      if (updates.isNotEmpty) {
        await _usersCollection.doc(user.uid).update(updates);
      }

      final userDoc = await _usersCollection.doc(user.uid).get();
      return Right(UserModel.fromFirestore(userDoc));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateUserRole({
    required String userId,
    required UserRole role,
  }) async {
    try {
      await _usersCollection.doc(userId).update({'role': role.value});
      return const Right(null);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAccount() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        return Left(AuthFailure.unauthorized());
      }

      await _usersCollection.doc(user.uid).delete();
      await user.delete();
      return const Right(null);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Stream<UserEntity?> get authStateChanges {
    return _firebaseAuth.authStateChanges().asyncMap((firebaseUser) async {
      if (firebaseUser == null) return null;

      try {
        final userDoc = await _usersCollection.doc(firebaseUser.uid).get();
        if (!userDoc.exists) return null;
        return UserModel.fromFirestore(userDoc);
      } catch (e) {
        return null;
      }
    });
  }

  @override
  Future<Either<Failure, bool>> isEmailRegistered(String email) async {
    try {
      final methods = await _firebaseAuth.fetchSignInMethodsForEmail(email);
      return Right(methods.isNotEmpty);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> sendEmailVerification() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        return Left(AuthFailure.unauthorized());
      }
      await user.sendEmailVerification();
      return const Right(null);
    } on firebase.FirebaseAuthException catch (e) {
      return Left(
        AuthFailure(
          message: e.message ?? 'Failed to send verification email',
          code: e.code,
        ),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> checkEmailVerification() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        return Left(AuthFailure.unauthorized());
      }

      await user.reload();
      final refreshedUser = _firebaseAuth.currentUser;

      if (refreshedUser == null) {
        return Left(AuthFailure.unauthorized());
      }

      return Right(refreshedUser.emailVerified);
    } on firebase.FirebaseAuthException catch (e) {
      return Left(
        AuthFailure(
          message: e.message ?? 'Failed to check verification',
          code: e.code,
        ),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null || user.email == null) {
        return Left(AuthFailure.unauthorized());
      }

      // Re-authenticate first
      final credential = firebase.EmailAuthProvider.credential(
        email: user.email!,
        password: currentPassword,
      );
      await user.reauthenticateWithCredential(credential);

      // Change password
      await user.updatePassword(newPassword);
      return const Right(null);
    } on firebase.FirebaseAuthException catch (e) {
      if (e.code == 'wrong-password') {
        return Left(AuthFailure.invalidCredentials());
      }
      return Left(
        AuthFailure(
          message: e.message ?? 'Failed to change password',
          code: e.code,
        ),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> updateEmail({
    required String newEmail,
    required String password,
  }) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null || user.email == null) {
        return Left(AuthFailure.unauthorized());
      }

      // Re-authenticate first
      final credential = firebase.EmailAuthProvider.credential(
        email: user.email!,
        password: password,
      );
      await user.reauthenticateWithCredential(credential);

      // Update email (sends verification)
      await user.verifyBeforeUpdateEmail(newEmail);

      // Update in Firestore
      await _usersCollection.doc(user.uid).update({'email': newEmail});

      final userDoc = await _usersCollection.doc(user.uid).get();
      return Right(UserModel.fromFirestore(userDoc));
    } on firebase.FirebaseAuthException catch (e) {
      if (e.code == 'wrong-password') {
        return Left(AuthFailure.invalidCredentials());
      }
      if (e.code == 'email-already-in-use') {
        return Left(AuthFailure.emailAlreadyInUse());
      }
      return Left(
        AuthFailure(
          message: e.message ?? 'Failed to update email',
          code: e.code,
        ),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> reauthenticate({
    required String password,
  }) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null || user.email == null) {
        return Left(AuthFailure.unauthorized());
      }

      final credential = firebase.EmailAuthProvider.credential(
        email: user.email!,
        password: password,
      );
      await user.reauthenticateWithCredential(credential);
      return const Right(null);
    } on firebase.FirebaseAuthException catch (e) {
      if (e.code == 'wrong-password') {
        return Left(AuthFailure.invalidCredentials());
      }
      return Left(
        AuthFailure(
          message: e.message ?? 'Failed to reauthenticate',
          code: e.code,
        ),
      );
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }
}
