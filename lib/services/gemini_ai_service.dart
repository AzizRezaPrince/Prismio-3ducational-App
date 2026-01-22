import 'package:google_generative_ai/google_generative_ai.dart';

import '../env.g.dart';
import '../utils/logger.dart';

/// A service class for interacting with the Google Gemini AI model.
class GeminiAIService {
  late final GenerativeModel _model;
  late final ChatSession _chat;
  bool _isInitialized = false;

  /// Initializes the Gemini AI service.
  /// This should be called once at app startup or when the AI chat is first accessed.
  Future<void> initialize() async {
    if (_isInitialized) return;

    if (Env.geminiApiKey.isEmpty || Env.geminiApiKey == 'YOUR_GEMINI_API_KEY') {
      AppLogger.log('Gemini AI API key is not set in .env. Gemini AI service will not function.', level: Level.error);
      return;
    }

    try {
      _model = GenerativeModel(
        model: 'gemini-pro', // Or 'gemini-pro-vision' for multimodal
        apiKey: Env.geminiApiKey,
      );
      _chat = _model.startChat(history: []);
      _isInitialized = true;
      AppLogger.log('GeminiAIService initialized.', level: Level.info);
    } catch (e, st) {
      AppLogger.log('Error initializing Gemini AI: $e', level: Level.error, error: e, stackTrace: st);
      _isInitialized = false; // Mark as not initialized on error
      rethrow;
    }
  }

  /// Sends a text message to the Gemini AI and returns its response.
  Future<String> sendMessage(String message) async {
    if (!_isInitialized) {
      AppLogger.log('GeminiAIService not initialized. Attempting to initialize...', level: Level.warning);
      try {
        await initialize();
        if (!_isInitialized) {
          return 'AI service is not available. Please ensure API key is set.';
        }
      } catch (e) {
        return 'AI service failed to initialize: $e';
      }
    }

    try {
      AppLogger.log('Sending message to Gemini AI: $message', level: Level.debug);
      final response = await _chat.sendMessage(Content.text(message));
      final String? textResponse = response.text;
      if (textResponse != null) {
        AppLogger.log('Received response from Gemini AI: $textResponse', level: Level.debug);
        return textResponse;
      } else {
        AppLogger.log('Gemini AI returned an empty response.', level: Level.warning);
        return 'I did not receive a clear response. Please try again.';
      }
    } catch (e, st) {
      AppLogger.log('Error sending message to Gemini AI: $e', level: Level.error, error: e, stackTrace: st);
      return 'Failed to get a response from AI: $e';
    }
  }

  /// Sends a multimodal message (text + image) to Gemini AI and returns its response.
  /// Requires `gemini-pro-vision` model.
  Future<String> sendMultimodalMessage(String text, List<Uint8List> imageBytesList) async {
    if (!_isInitialized) {
      AppLogger.log('GeminiAIService not initialized. Attempting to initialize...', level: Level.warning);
      try {
        await initialize();
        if (!_isInitialized) {
          return 'AI service is not available. Please ensure API key is set.';
        }
      } catch (e) {
        return 'AI service failed to initialize: $e';
      }
    }

    if (_model.modelName != 'gemini-pro-vision') {
      AppLogger.log('Current Gemini model is not configured for multimodal input. Consider re-initializing with gemini-pro-vision.', level: Level.warning);
      return 'Multimodal input requires a different AI model (e.g., gemini-pro-vision).';
    }

    final content = [
      Content.text(text),
      ...imageBytesList.map((bytes) => Content.data('image/jpeg', bytes)), // Assuming JPEG
    ];

    try {
      AppLogger.log('Sending multimodal message to Gemini AI.', level: Level.debug);
      final response = await _model.generateContent(content);
      final String? textResponse = response.text;
      if (textResponse != null) {
        AppLogger.log('Received multimodal response from Gemini AI: $textResponse', level: Level.debug);
        return textResponse;
      } else {
        AppLogger.log('Gemini AI returned an empty multimodal response.', level: Level.warning);
        return 'I did not receive a clear response. Please try again.';
      }
    } catch (e, st) {
      AppLogger.log('Error sending multimodal message to Gemini AI: $e', level: Level.error, error: e, stackTrace: st);
      return 'Failed to get a response from AI: $e';
    }
  }

  /// Clears the chat history.
  void clearChatHistory() {
    if (_isInitialized) {
      _chat = _model.startChat(history: []);
      AppLogger.log('Gemini AI chat history cleared.', level: Level.info);
    }
  }

  bool get isReady => _isInitialized;
}
