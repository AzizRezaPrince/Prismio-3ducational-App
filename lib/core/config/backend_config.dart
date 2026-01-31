/// Backend API Configuration
class BackendConfig {
  // Development: Local backend
  static const String devBaseUrl = 'http://localhost:8000/api';

  // Production: Replace with your production API URL
  static const String prodBaseUrl = 'https://prismio-backend.run.app/api';

  /// Get the current base URL based on environment
  /// Change isDevelopment to false for production
  static String getBaseUrl({bool isDevelopment = true}) {
    return isDevelopment ? devBaseUrl : prodBaseUrl;
  }
}
