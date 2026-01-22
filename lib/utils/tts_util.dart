import 'package:flutter_tts/flutter_tts.dart';

import '../generated/l10n.dart';
import 'app_utils.dart';
import 'logger.dart';

/// A utility class for Text-to-Speech (TTS) functionality.
/// Uses `flutter_tts` package.
class TTSUtil {
  TTSUtil._internal(); // Private constructor for singleton

  static final TTSUtil _instance = TTSUtil._internal();

  factory TTSUtil() => _instance;

  final FlutterTts _flutterTts = FlutterTts();
  bool _isInitialized = false;

  /// Initializes the TTS engine.
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      await _flutterTts.setLanguage("en-US"); // Default language
      await _flutterTts.setSpeechRate(0.5); // Default speech rate
      await _flutterTts.setVolume(1.0); // Default volume
      await _flutterTts.setPitch(1.0); // Default pitch

      _flutterTts.setStartHandler(() {
        AppLogger.log("TTS Speaking Started", level: Level.debug);
      });

      _flutterTts.setCompletionHandler(() {
        AppLogger.log("TTS Speaking Completed", level: Level.debug);
      });

      _flutterTts.setCancelHandler(() {
        AppLogger.log("TTS Speaking Cancelled", level: Level.debug);
      });

      _flutterTts.setErrorHandler((message) {
        AppLogger.log("TTS Error: $message", level: Level.error);
        AppUtils.showSnackBar(S.current.ttsError(message.toString()));
      });

      _isInitialized = true;
      AppLogger.log('TTSUtil initialized.', level: Level.info);
    } catch (e, st) {
      AppLogger.log('Error initializing TTS: $e', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.ttsInitializationError);
    }
  }

  /// Speaks the given [text].
  Future<void> speak(String text) async {
    if (!_isInitialized) {
      await initialize();
    }
    if (text.isEmpty) {
      AppLogger.log('Attempted to speak empty text.', level: Level.warning);
      return;
    }
    try {
      await _flutterTts.speak(text);
    } catch (e, st) {
      AppLogger.log('Error speaking text: $e', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.ttsSpeakingError);
    }
  }

  /// Stops any ongoing speech.
  Future<void> stop() async {
    try {
      await _flutterTts.stop();
    } catch (e, st) {
      AppLogger.log('Error stopping TTS: $e', level: Level.error, error: e, stackTrace: st);
    }
  }

  /// Pauses any ongoing speech. (Availability depends on platform)
  Future<void> pause() async {
    try {
      await _flutterTts.pause();
    } catch (e, st) {
      AppLogger.log('Error pausing TTS: $e', level: Level.error, error: e, stackTrace: st);
    }
  }

  /// Sets the language for speech.
  /// Example: "en-US", "es-ES"
  Future<void> setLanguage(String language) async {
    if (!_isInitialized) {
      await initialize();
    }
    try {
      await _flutterTts.setLanguage(language);
      AppLogger.log('TTS language set to: $language', level: Level.info);
    } catch (e, st) {
      AppLogger.log('Error setting TTS language: $e', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.ttsLanguageError(language));
    }
  }

  /// Sets the speech rate. (0.0 to 1.0)
  Future<void> setSpeechRate(double rate) async {
    if (!_isInitialized) {
      await initialize();
    }
    try {
      await _flutterTts.setSpeechRate(rate);
      AppLogger.log('TTS speech rate set to: $rate', level: Level.info);
    } catch (e, st) {
      AppLogger.log('Error setting TTS speech rate: $e', level: Level.error, error: e, stackTrace: st);
    }
  }

  /// Sets the speech pitch. (0.5 to 2.0)
  Future<void> setPitch(double pitch) async {
    if (!_isInitialized) {
      await initialize();
    }
    try {
      await _flutterTts.setPitch(pitch);
      AppLogger.log('TTS pitch set to: $pitch', level: Level.info);
    } catch (e, st) {
      AppLogger.log('Error setting TTS pitch: $e', level: Level.error, error: e, stackTrace: st);
    }
  }

  /// Sets the speech volume. (0.0 to 1.0)
  Future<void> setVolume(double volume) async {
    if (!_isInitialized) {
      await initialize();
    }
    try {
      await _flutterTts.setVolume(volume);
      AppLogger.log('TTS volume set to: $volume', level: Level.info);
    } catch (e, st) {
      AppLogger.log('Error setting TTS volume: $e', level: Level.error, error: e, stackTrace: st);
    }
  }

  /// Disposes the TTS engine resources.
  Future<void> dispose() async {
    if (_isInitialized) {
      try {
        await _flutterTts.stop();
        // There's no explicit dispose method for FlutterTts,
        // but stopping and nullifying might help clean up.
        _isInitialized = false;
        AppLogger.log('TTSUtil disposed.', level: Level.info);
      } catch (e, st) {
        AppLogger.log('Error disposing TTS: $e', level: Level.error, error: e, stackTrace: st);
      }
    }
  }
}
