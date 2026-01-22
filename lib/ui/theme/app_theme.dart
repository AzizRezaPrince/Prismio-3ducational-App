import 'package:flutter/material.dart';

/// Defines the color palette and typography for the application.
class AppTheme {
  // Light Theme Colors
  static const Color primaryColorLight = Color(0xFF6200EE); // Deep Purple
  static const Color primaryVariantLight = Color(0xFF3700B3);
  static const Color secondaryColorLight = Color(0xFF03DAC6); // Teal
  static const Color secondaryVariantLight = Color(0xFF018786);
  static const Color backgroundColorLight = Color(0xFFFFFFFF); // White
  static const Color surfaceColorLight = Color(0xFFFFFFFF);
  static const Color errorColorLight = Color(0xFFB00020); // Red
  static const Color onPrimaryColorLight = Color(0xFFFFFFFF);
  static const Color onSecondaryColorLight = Color(0xFF000000);
  static const Color onBackgroundColorLight = Color(0xFF000000);
  static const Color onSurfaceColorLight = Color(0xFF000000);
  static const Color onErrorColorLight = Color(0xFFFFFFFF);
  static const Color textColorLight = Colors.black87;
  static const Color accentColorLight = Color(0xFF03DAC6); // Same as secondary for general use

  // Dark Theme Colors
  static const Color primaryColorDark = Color(0xFFBB86FC); // Light Purple
  static const Color primaryVariantDark = Color(0xFF3700B3);
  static const Color secondaryColorDark = Color(0xFF03DAC6); // Teal
  static const Color secondaryVariantDark = Color(0xFF03DAC6);
  static const Color backgroundColorDark = Color(0xFF121212); // Dark Grey
  static const Color surfaceColorDark = Color(0xFF1E1E1E);
  static const Color errorColorDark = Color(0xFFCF6679); // Light Red
  static const Color onPrimaryColorDark = Color(0xFF000000);
  static const Color onSecondaryColorDark = Color(0xFF000000);
  static const Color onBackgroundColorDark = Color(0xFFFFFFFF);
  static const Color onSurfaceColorDark = Color(0xFFFFFFFF);
  static const Color onErrorColorDark = Color(0xFF000000);
  static const Color textColorDark = Colors.white70;
  static const Color accentColorDark = Color(0xFF03DAC6); // Same as secondary for general use

  // Text Theme (can be customized further)
  static TextTheme _buildTextTheme(TextTheme base, Color textColor) {
    return base.copyWith(
      displayLarge: base.displayLarge?.copyWith(fontSize: 96, color: textColor),
      displayMedium: base.displayMedium?.copyWith(fontSize: 60, color: textColor),
      displaySmall: base.displaySmall?.copyWith(fontSize: 48, color: textColor),
      headlineLarge: base.headlineLarge?.copyWith(fontSize: 40, color: textColor, fontWeight: FontWeight.bold),
      headlineMedium: base.headlineMedium?.copyWith(fontSize: 34, color: textColor, fontWeight: FontWeight.bold),
      headlineSmall: base.headlineSmall?.copyWith(fontSize: 24, color: textColor, fontWeight: FontWeight.bold),
      titleLarge: base.titleLarge?.copyWith(fontSize: 20, color: textColor, fontWeight: FontWeight.w500),
      titleMedium: base.titleMedium?.copyWith(fontSize: 16, color: textColor, fontWeight: FontWeight.w500),
      titleSmall: base.titleSmall?.copyWith(fontSize: 14, color: textColor, fontWeight: FontWeight.w500),
      bodyLarge: base.bodyLarge?.copyWith(fontSize: 16, color: textColor),
      bodyMedium: base.bodyMedium?.copyWith(fontSize: 14, color: textColor),
      bodySmall: base.bodySmall?.copyWith(fontSize: 12, color: textColor),
      labelLarge: base.labelLarge?.copyWith(fontSize: 14, color: textColor, fontWeight: FontWeight.bold),
      labelMedium: base.labelMedium?.copyWith(fontSize: 12, color: textColor),
      labelSmall: base.labelSmall?.copyWith(fontSize: 10, color: textColor),
    );
  }

  // Light Theme
  static ThemeData get lightTheme {
    final base = ThemeData.light();
    return base.copyWith(
      colorScheme: const ColorScheme.light(
        primary: primaryColorLight,
        primaryContainer: primaryVariantLight,
        secondary: secondaryColorLight,
        secondaryContainer: secondaryVariantLight,
        surface: surfaceColorLight,
        background: backgroundColorLight,
        error: errorColorLight,
        onPrimary: onPrimaryColorLight,
        onSecondary: onSecondaryColorLight,
        onSurface: onSurfaceColorLight,
        onBackground: onBackgroundColorLight,
        onError: onErrorColorLight,
      ),
      scaffoldBackgroundColor: backgroundColorLight,
      appBarTheme: const AppBarTheme(
        color: primaryColorLight,
        foregroundColor: onPrimaryColorLight,
        elevation: 4,
        centerTitle: true,
        iconTheme: IconThemeData(color: onPrimaryColorLight),
        titleTextStyle: TextStyle(
          color: onPrimaryColorLight,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: secondaryColorLight,
        foregroundColor: onSecondaryColorLight,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColorLight,
          foregroundColor: onPrimaryColorLight,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: _buildTextTheme(base.textTheme, onPrimaryColorLight).labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColorLight,
          textStyle: _buildTextTheme(base.textTheme, primaryColorLight).labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryColorLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: primaryColorLight.withOpacity(0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryColorLight, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: errorColorLight),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: errorColorLight, width: 2),
        ),
        labelStyle: const TextStyle(color: primaryColorLight),
        hintStyle: TextStyle(color: textColorLight.withOpacity(0.6)),
        filled: true,
        fillColor: surfaceColorLight,
      ),
      textTheme: _buildTextTheme(base.textTheme, textColorLight),
      primaryTextTheme: _buildTextTheme(base.primaryTextTheme, onPrimaryColorLight),
      // Add other component themes as needed
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        color: surfaceColorLight,
      ),
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: surfaceColorLight,
        titleTextStyle: _buildTextTheme(base.textTheme, onSurfaceColorLight).titleLarge,
        contentTextStyle: _buildTextTheme(base.textTheme, onSurfaceColorLight).bodyMedium,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surfaceColorLight,
        selectedItemColor: primaryColorLight,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      iconTheme: const IconThemeData(color: textColorLight),
      primaryIconTheme: const IconThemeData(color: onPrimaryColorLight),
    );
  }

  // Dark Theme
  static ThemeData get darkTheme {
    final base = ThemeData.dark();
    return base.copyWith(
      colorScheme: const ColorScheme.dark(
        primary: primaryColorDark,
        primaryContainer: primaryVariantDark,
        secondary: secondaryColorDark,
        secondaryContainer: secondaryVariantDark,
        surface: surfaceColorDark,
        background: backgroundColorDark,
        error: errorColorDark,
        onPrimary: onPrimaryColorDark,
        onSecondary: onSecondaryColorDark,
        onSurface: onSurfaceColorDark,
        onBackground: onBackgroundColorDark,
        onError: onErrorColorDark,
      ),
      scaffoldBackgroundColor: backgroundColorDark,
      appBarTheme: const AppBarTheme(
        color: surfaceColorDark, // Use surface for dark app bars usually
        foregroundColor: onSurfaceColorDark,
        elevation: 4,
        centerTitle: true,
        iconTheme: IconThemeData(color: onSurfaceColorDark),
        titleTextStyle: TextStyle(
          color: onSurfaceColorDark,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: secondaryColorDark,
        foregroundColor: onSecondaryColorDark,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColorDark,
          foregroundColor: onPrimaryColorDark,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: _buildTextTheme(base.textTheme, onPrimaryColorDark).labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColorDark,
          textStyle: _buildTextTheme(base.textTheme, primaryColorDark).labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryColorDark),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: primaryColorDark.withOpacity(0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryColorDark, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: errorColorDark),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: errorColorDark, width: 2),
        ),
        labelStyle: const TextStyle(color: primaryColorDark),
        hintStyle: TextStyle(color: textColorDark.withOpacity(0.6)),
        filled: true,
        fillColor: surfaceColorDark,
      ),
      textTheme: _buildTextTheme(base.textTheme, textColorDark),
      primaryTextTheme: _buildTextTheme(base.primaryTextTheme, onPrimaryColorDark),
      // Add other component themes as needed
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        color: surfaceColorDark,
      ),
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: surfaceColorDark,
        titleTextStyle: _buildTextTheme(base.textTheme, onSurfaceColorDark).titleLarge,
        contentTextStyle: _buildTextTheme(base.textTheme, onSurfaceColorDark).bodyMedium,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surfaceColorDark,
        selectedItemColor: primaryColorDark,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      iconTheme: const IconThemeData(color: textColorDark),
      primaryIconTheme: const IconThemeData(color: onPrimaryColorDark),
    );
  }
}
