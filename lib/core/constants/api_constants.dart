/// API and external service constants
class ApiConstants {
  ApiConstants._();

  // Gemini AI
  static const String geminiBaseUrl =
      'https://generativelanguage.googleapis.com';
  static const String geminiModel = 'gemini-1.5-flash';

  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // Retry Configuration
  static const int maxRetries = 3;
  static const Duration retryDelay = Duration(seconds: 2);
}
