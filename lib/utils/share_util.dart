import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../generated/l10n.dart';
import 'app_utils.dart';
import 'logger.dart';

/// A utility class for sharing content from the application.
class ShareUtil {
  /// Shares text content.
  static Future<void> shareText(String text, {String? subject}) async {
    try {
      await Share.share(text, subject: subject);
      AppLogger.log('Shared text: "$text"', level: Level.info);
    } catch (e, st) {
      AppLogger.log('Error sharing text: $e', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.shareFailed);
    }
  }

  /// Shares a file from a given path.
  static Future<void> shareFile(String filePath, {String? text, String? subject}) async {
    try {
      final XFile file = XFile(filePath);
      await Share.shareXFiles([file], text: text, subject: subject);
      AppLogger.log('Shared file: "$filePath"', level: Level.info);
    } catch (e, st) {
      AppLogger.log('Error sharing file: $e', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.shareFailed);
    }
  }

  /// Shares multiple files from given paths.
  static Future<void> shareFiles(List<String> filePaths, {String? text, String? subject}) async {
    try {
      final List<XFile> files = filePaths.map((path) => XFile(path)).toList();
      await Share.shareXFiles(files, text: text, subject: subject);
      AppLogger.log('Shared multiple files: ${filePaths.join(", ")}', level: Level.info);
    } catch (e, st) {
      AppLogger.log('Error sharing multiple files: $e', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.shareFailed);
    }
  }

  /// Shares a URL.
  static Future<void> shareUrl(String url, {String? text, String? subject}) async {
    try {
      await Share.share(url, subject: subject); // Share_plus handles URLs within text
      AppLogger.log('Shared URL: "$url"', level: Level.info);
    } catch (e, st) {
      AppLogger.log('Error sharing URL: $e', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.shareFailed);
    }
  }
}
