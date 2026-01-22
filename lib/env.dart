/// Environment variables for the application.
/// 
/// To use environment variables, create a `.env` file in the project root
/// with the following variables:
/// 
/// REVENUECAT_APPLE_API_KEY=your_key_here
/// REVENUECAT_GOOGLE_API_KEY=your_key_here
/// GEMINI_API_KEY=your_key_here
/// THREE_D_MODEL_API_BASE_URL=https://api.example.com
/// THREE_D_MODEL_API_KEY=your_key_here
/// 
/// For now, we use default/placeholder values.
class Env {
  static const String revenuecatAppleApiKey = '';
  static const String revenuecatGoogleApiKey = '';
  static const String geminiApiKey = '';
  static const String threeDModelApiBaseUrl = 'https://api.example.com';
  static const String threeDModelApiKey = '';
}
