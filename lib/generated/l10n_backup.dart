import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;

/// Generated localization class
class S {
  S(this.locale);

  final Locale locale;

  static S? _instance;

  static S get current => _instance ?? S(const Locale('en'));

  static S of(BuildContext context) {
    return Localizations.of<S>(context, S) ?? current;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
  ];

  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  // Offline mode
  String get offlineModeWarning => locale.languageCode == 'es'
      ? 'Estás en modo sin conexión'
      : 'You are in offline mode';

  // Auth errors
  String get invalidEmailFormat => locale.languageCode == 'es'
      ? 'Formato de correo inválido'
      : 'Invalid email format';

  String get passwordMinLength => locale.languageCode == 'es'
      ? 'La contraseña debe tener al menos 6 caracteres'
      : 'Password must be at least 6 characters';

  String get registrationFailed => locale.languageCode == 'es'
      ? 'El registro falló'
      : 'Registration failed';

  String get loginFailed => locale.languageCode == 'es'
      ? 'El inicio de sesión falló'
      : 'Login failed';

  String get passwordResetFailed => locale.languageCode == 'es'
      ? 'El restablecimiento de contraseña falló'
      : 'Password reset failed';

  String get passwordUpdateFailed => locale.languageCode == 'es'
      ? 'La actualización de contraseña falló'
      : 'Password update failed';

  String get accountDeletionFailed => locale.languageCode == 'es'
      ? 'La eliminación de cuenta falló'
      : 'Account deletion failed';
}

/// Localization delegate
class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'es'].contains(locale.languageCode);
  }

  @override
  Future<S> load(Locale locale) {
    S._instance = S(locale);
    return Future.value(S._instance!);
  }

  @override
  bool shouldReload(LocalizationsDelegate<S> old) => false;
}
