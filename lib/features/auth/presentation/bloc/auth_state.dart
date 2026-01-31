import 'package:equatable/equatable.dart';
import '../../domain/entities/user_entity.dart';

/// Auth states
abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class AuthInitial extends AuthState {
  const AuthInitial();
}

/// Loading state
class AuthLoading extends AuthState {
  const AuthLoading();
}

/// Authenticated state
class AuthAuthenticated extends AuthState {
  final UserEntity user;

  const AuthAuthenticated({required this.user});

  @override
  List<Object?> get props => [user];
}

/// Unauthenticated state
class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

/// Auth error state
class AuthError extends AuthState {
  final String message;

  const AuthError({required this.message});

  @override
  List<Object?> get props => [message];
}

/// Password reset email sent
class AuthPasswordResetSent extends AuthState {
  final String email;

  const AuthPasswordResetSent({required this.email});

  @override
  List<Object?> get props => [email];
}

/// Profile updated
class AuthProfileUpdated extends AuthState {
  final UserEntity user;

  const AuthProfileUpdated({required this.user});

  @override
  List<Object?> get props => [user];
}

/// Email verification sent
class AuthEmailVerificationSent extends AuthState {
  const AuthEmailVerificationSent();
}

/// Email verified
class AuthEmailVerified extends AuthState {
  final UserEntity user;

  const AuthEmailVerified({required this.user});

  @override
  List<Object?> get props => [user];
}

/// Password changed successfully
class AuthPasswordChanged extends AuthState {
  const AuthPasswordChanged();
}

/// Email updated successfully
class AuthEmailUpdated extends AuthState {
  final UserEntity user;

  const AuthEmailUpdated({required this.user});

  @override
  List<Object?> get props => [user];
}
