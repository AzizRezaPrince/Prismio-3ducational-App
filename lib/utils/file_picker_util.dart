import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:mime/mime.dart';
import 'package:permission_handler/permission_handler.dart';

import '../generated/l10n.dart';
import 'app_utils.dart'; // For showSnackBar, etc.
import 'logger.dart';
import 'permission_util.dart';

/// A utility class for picking files from the device.
class FilePickerUtil {
  /// Picks a single file of any type.
  /// Returns the [File] object if successful, null otherwise.
  static Future<File?> pickSingleFile() async {
    return _pickFile(allowMultiple: false);
  }

  /// Picks multiple files of any type.
  /// Returns a list of [File] objects if successful, null otherwise.
  static Future<List<File>?> pickMultipleFiles() async {
    final result = await _pickFile(allowMultiple: true);
    if (result is List<File>) {
      return result;
    }
    if (result is File) {
      return [result];
    }
    return null;
  }

  /// Picks a single image file.
  /// Returns the [File] object if successful, null otherwise.
  static Future<File?> pickImageFile() async {
    return _pickFile(type: FileType.image, allowMultiple: false);
  }

  /// Picks a single video file.
  /// Returns the [File] object if successful, null otherwise.
  static Future<File?> pickVideoFile() async {
    return _pickFile(type: FileType.video, allowMultiple: false);
  }

  /// Picks a single audio file.
  /// Returns the [File] object if successful, null otherwise.
  static Future<File?> pickAudioFile() async {
    return _pickFile(type: FileType.audio, allowMultiple: false);
  }

  /// Picks a single PDF file.
  /// Returns the [File] object if successful, null otherwise.
  static Future<File?> pickPdfFile() async {
    return _pickFile(type: FileType.custom, allowedExtensions: ['pdf'], allowMultiple: false);
  }

  /// Internal method to handle file picking logic.
  static Future<dynamic> _pickFile({
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    bool allowMultiple = false,
  }) async {
    final status = await PermissionUtil.requestStoragePermission();
    if (!status.isGranted) {
      AppUtils.showSnackBar(S.current.storagePermissionDenied);
      return null;
    }

    try {
      final result = await FilePicker.platform.pickFiles(
        type: type,
        allowedExtensions: allowedExtensions,
        allowMultiple: allowMultiple,
        withData: true, // Needed to get file bytes for web, but files on mobile
      );

      if (result != null && result.files.isNotEmpty) {
        if (allowMultiple) {
          return result.files.map((platformFile) => File(platformFile.path!)).toList();
        } else {
          return File(result.files.first.path!);
        }
      } else {
        AppLogger.log('File picking cancelled by user.', level: Level.info);
        return null;
      }
    } catch (e, st) {
      AppLogger.log('Error picking file: $e', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.filePickingError(e.toString()));
      return null;
    }
  }

  /// Gets the MIME type of a file.
  static String? getMimeType(File file) {
    return lookupMimeType(file.path);
  }

  /// Gets the file extension from a file path.
  static String? getFileExtension(File file) {
    return file.path.split('.').last;
  }
}
