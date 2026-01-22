import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

import '../generated/l10n.dart';
import 'app_utils.dart';
import 'logger.dart';
import 'permission_util.dart';

/// A utility class for recording audio.
/// Uses the `record` package.
class RecorderUtil {
  RecorderUtil._internal(); // Private constructor for singleton

  static final RecorderUtil _instance = RecorderUtil._internal();

  factory RecorderUtil() => _instance;

  final Record _audioRecorder = Record();
  String? _currentRecordingPath;

  /// Checks if recording is currently in progress.
  Future<bool> isRecording() async {
    return await _audioRecorder.isRecording();
  }

  /// Starts an audio recording.
  /// Returns the path to the recorded file if successful, null otherwise.
  Future<String?> startRecording() async {
    final status = await PermissionUtil.requestMicrophonePermission();
    if (!status.isGranted) {
      AppUtils.showSnackBar(S.current.microphonePermissionDenied);
      return null;
    }

    try {
      if (await _audioRecorder.hasPermission()) {
        final Directory appDocDir = await getApplicationDocumentsDirectory();
        final String filePath = '${appDocDir.path}/audio_${DateTime.now().millisecondsSinceEpoch}.m4a';

        await _audioRecorder.start(
          path: filePath,
          encoder: AudioEncoder.aacLc, // Recommended for general use
          bitRate: 128000,
          samplingRate: 44100,
        );
        _currentRecordingPath = filePath;
        AppLogger.log('Recording started to: $_currentRecordingPath', level: Level.info);
        return filePath;
      }
    } catch (e, st) {
      AppLogger.log('Error starting recording: $e', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.audioRecordingStartError);
    }
    return null;
  }

  /// Stops the current audio recording.
  /// Returns the path to the recorded file if successful, null otherwise.
  Future<String?> stopRecording() async {
    try {
      final String? path = await _audioRecorder.stop();
      if (path != null) {
        AppLogger.log('Recording stopped. File saved to: $path', level: Level.info);
        _currentRecordingPath = null; // Clear current path after stopping
        return path;
      } else {
        AppLogger.log('Stop recording returned null path.', level: Level.warning);
        AppUtils.showSnackBar(S.current.audioRecordingStopError);
        return null;
      }
    } catch (e, st) {
      AppLogger.log('Error stopping recording: $e', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.audioRecordingStopError);
      return null;
    }
  }

  /// Pauses the current audio recording.
  Future<void> pauseRecording() async {
    try {
      await _audioRecorder.pause();
      AppLogger.log('Recording paused.', level: Level.info);
    } catch (e, st) {
      AppLogger.log('Error pausing recording: $e', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.audioRecordingPauseError);
    }
  }

  /// Resumes a paused audio recording.
  Future<void> resumeRecording() async {
    try {
      await _audioRecorder.resume();
      AppLogger.log('Recording resumed.', level: Level.info);
    } catch (e, st) {
      AppLogger.log('Error resuming recording: $e', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.audioRecordingResumeError);
    }
  }

  /// Disposes the audio recorder resources.
  Future<void> dispose() async {
    try {
      await _audioRecorder.dispose();
      AppLogger.log('RecorderUtil disposed.', level: Level.info);
    } catch (e, st) {
      AppLogger.log('Error disposing recorder: $e', level: Level.error, error: e, stackTrace: st);
    }
  }

  /// Gets the current recording path.
  String? get currentRecordingPath => _currentRecordingPath;
}
