import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/firebase_auth_service.dart';
import '../../utils/logger.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseAuthService _firebaseAuthService;
  late StreamSubscription<dynamic> _userSubscription;

  AuthBloc({required FirebaseAuthService firebaseAuthService})
      : _firebaseAuthService = firebaseAuthService,
        super(const AuthState()) {
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<AuthSignUpRequested>(_onAuthSignUpRequested);
    on<AuthSignInRequested>(_onAuthSignInRequested);
    on<AuthSignOutRequested>(_onAuthSignOutRequested);
    on<AuthPasswordResetRequested>(_onAuthPasswordResetRequested);
    on<AuthUserChanged>(_onAuthUserChanged);

    _userSubscription = _firebaseAuthService.userChanges.listen(
      (user) {
        add(AuthUserChanged(userId: user?.uid));
      },
    );
  }

  Future<void> _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final currentUser = _firebaseAuthService.currentUser;
      if (currentUser != null) {
        emit(state.copyWith(
          status: AuthStatus.authenticated,
          userId: currentUser.uid,
        ));
      } else {
        emit(state.copyWith(status: AuthStatus.unauthenticated));
      }
    } catch (e) {
      AppLogger.log('Error checking auth: $e');
      emit(state.copyWith(
        status: AuthStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onAuthSignUpRequested(
    AuthSignUpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final userCredential = await _firebaseAuthService.registerWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );
      emit(state.copyWith(
        status: AuthStatus.authenticated,
        userId: userCredential.user?.uid,
      ));
    } catch (e) {
      AppLogger.log('Sign up error: $e', level: Level.error);
      emit(state.copyWith(
        status: AuthStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onAuthSignInRequested(
    AuthSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final userCredential = await _firebaseAuthService.signInWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );
      emit(state.copyWith(
        status: AuthStatus.authenticated,
        userId: userCredential.user?.uid,
      ));
    } catch (e) {
      AppLogger.log('Sign in error: $e', level: Level.error);
      emit(state.copyWith(
        status: AuthStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onAuthSignOutRequested(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      await _firebaseAuthService.signOut();
      emit(state.copyWith(status: AuthStatus.unauthenticated));
    } catch (e) {
      AppLogger.log('Sign out error: $e', level: Level.error);
      emit(state.copyWith(
        status: AuthStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onAuthPasswordResetRequested(
    AuthPasswordResetRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      await _firebaseAuthService.sendPasswordResetEmail(event.email);
    } catch (e) {
      AppLogger.log('Password reset error: $e', level: Level.error);
      emit(state.copyWith(
        status: AuthStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onAuthUserChanged(
    AuthUserChanged event,
    Emitter<AuthState> emit,
  ) async {
    if (event.userId != null) {
      emit(state.copyWith(
        status: AuthStatus.authenticated,
        userId: event.userId,
      ));
    } else {
      emit(state.copyWith(status: AuthStatus.unauthenticated));
    }
  }

  @override
  Future<void> close() {
    _userSubscription.cancel();
    return super.close();
  }
}
