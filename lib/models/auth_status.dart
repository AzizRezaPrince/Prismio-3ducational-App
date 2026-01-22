/// Represents the authentication status of the user.
enum AuthStatus {
  /// Initial state, typically before any authentication checks are performed.
  initial,

  /// User is authenticated.
  authenticated,

  /// User is not authenticated.
  unauthenticated,
}
