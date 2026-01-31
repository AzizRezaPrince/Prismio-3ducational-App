import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

/// App logger utility
class AppLogger {
  AppLogger._();

  static const String _name = 'Prismio';

  /// Log debug message
  static void debug(String message, {String? tag}) {
    if (kDebugMode) {
      developer.log(message, name: tag ?? _name, level: 500);
    }
  }

  /// Log info message
  static void info(String message, {String? tag}) {
    if (kDebugMode) {
      developer.log('💡 $message', name: tag ?? _name, level: 800);
    }
  }

  /// Log warning message
  static void warning(String message, {String? tag}) {
    if (kDebugMode) {
      developer.log('⚠️ $message', name: tag ?? _name, level: 900);
    }
  }

  /// Log error message
  static void error(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (kDebugMode) {
      developer.log(
        '❌ $message',
        name: tag ?? _name,
        level: 1000,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// Log API request
  static void apiRequest(String method, String url, {dynamic body}) {
    if (kDebugMode) {
      developer.log(
        '🌐 $method $url${body != null ? '\nBody: $body' : ''}',
        name: '$_name/API',
      );
    }
  }

  /// Log API response
  static void apiResponse(int statusCode, String url, {dynamic body}) {
    if (kDebugMode) {
      final emoji = statusCode >= 200 && statusCode < 300 ? '✅' : '❌';
      developer.log('$emoji [$statusCode] $url', name: '$_name/API');
    }
  }

  /// Log bloc event
  static void blocEvent(String blocName, String event) {
    if (kDebugMode) {
      developer.log('📦 $blocName -> $event', name: '$_name/BLoC');
    }
  }

  /// Log bloc state change
  static void blocTransition(String blocName, String from, String to) {
    if (kDebugMode) {
      developer.log('📦 $blocName: $from -> $to', name: '$_name/BLoC');
    }
  }

  /// Log navigation
  static void navigation(String route) {
    if (kDebugMode) {
      developer.log('🧭 Navigating to: $route', name: '$_name/Navigation');
    }
  }
}
