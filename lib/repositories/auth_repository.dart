import '../services/firebase_auth_service.dart';

class AuthRepository {
  final FirebaseAuthService _firebaseAuthService;

  AuthRepository({required FirebaseAuthService firebaseAuthService})
      : _firebaseAuthService = firebaseAuthService;

  Future<void> signUp({required String email, required String password}) async {
    await _firebaseAuthService.registerWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<void> signIn({required String email, required String password}) async {
    await _firebaseAuthService.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<void> signOut() async {
    await _firebaseAuthService.signOut();
  }

  Future<void> sendPasswordResetEmail({required String email}) async {
    await _firebaseAuthService.sendPasswordResetEmail(email);
  }

  Future<void> updatePassword({required String newPassword}) async {
    await _firebaseAuthService.updatePassword(newPassword);
  }

  Future<void> deleteAccount() async {
    await _firebaseAuthService.deleteAccount();
  }

  String? getCurrentUserId() {
    return _firebaseAuthService.currentUser?.uid;
  }

  Stream<String?> get userIdStream => _firebaseAuthService.userChanges.map((user) => user?.uid);
}
