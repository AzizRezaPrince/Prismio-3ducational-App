import '../generated/l10n.dart';

/// A utility class for common input validation logic.
class Validators {
  /// Validates an email address.
  /// Returns null if valid, otherwise an error message.
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return S.current.emailRequired;
    }
    final emailRegExp = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegExp.hasMatch(value)) {
      return S.current.invalidEmailFormat;
    }
    return null;
  }

  /// Validates a password.
  /// Requires at least 8 characters, one uppercase, one lowercase, one digit, and one special character.
  /// Returns null if valid, otherwise an error message.
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return S.current.passwordRequired;
    }
    if (value.length < 8) {
      return S.current.passwordMinLength;
    }
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return S.current.passwordUppercase;
    }
    if (!value.contains(RegExp(r'[a-z]'))) {
      return S.current.passwordLowercase;
    }
    if (!value.contains(RegExp(r'[0-9]'))) {
      return S.current.passwordDigit;
    }
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return S.current.passwordSpecialChar;
    }
    return null;
  }

  /// Confirms a password matches another password.
  /// Returns null if they match, otherwise an error message.
  static String? confirmPassword(String? password, String? confirmPassword) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return S.current.confirmPasswordRequired;
    }
    if (password != confirmPassword) {
      return S.current.passwordsDoNotMatch;
    }
    return null;
  }

  /// Validates a non-empty string.
  /// Returns null if valid, otherwise an error message.
  static String? validateNonEmpty(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return S.current.fieldRequired(fieldName);
    }
    return null;
  }

  /// Validates a username.
  /// Requires at least 3 characters and only alphanumeric characters.
  static String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return S.current.usernameRequired;
    }
    if (value.length < 3) {
      return S.current.usernameMinLength;
    }
    if (!RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(value)) {
      return S.current.usernameAlphanumeric;
    }
    return null;
  }

  /// Validates a URL.
  /// Returns null if valid, otherwise an error message.
  static String? validateUrl(String? value) {
    if (value == null || value.isEmpty) {
      return null; // URL is optional
    }
    final urlRegExp = RegExp(
      r'^(https?):\/\/' // http or https
      r'((([a-z\d]([a-z\d-]*[a-z\d])*)\.)*[a-z\d]([a-z\d-]*[a-z\d])*' // domain name
      r'(:\d+)?(\/[-a-z\d%_.~+]*)*' // port and path
      r'(\?[;&a-z\d%_.~+=-]*)?' // query string
      r'(#[-a-z\d_]*)?$', // fragment locator
      caseSensitive: false,
    );
    if (!urlRegExp.hasMatch(value)) {
      return S.current.invalidUrlFormat;
    }
    return null;
  }

  /// Validates a number is not empty and is a valid integer.
  static String? validateInteger(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return S.current.fieldRequired(fieldName);
    }
    if (int.tryParse(value) == null) {
      return S.current.invalidNumberFormat;
    }
    return null;
  }

  /// Validates a number is not empty and is a valid double.
  static String? validateDouble(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return S.current.fieldRequired(fieldName);
    }
    if (double.tryParse(value) == null) {
      return S.current.invalidNumberFormat;
    }
    return null;
  }
}
