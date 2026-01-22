import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../generated/l10n.dart';
import 'logger.dart';

/// A collection of general utility functions for the application.
class AppUtils {
  static final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();

  /// Shows a [SnackBar] with the given [message].
  static void showSnackBar(String message, {Color? backgroundColor, Duration? duration}) {
    scaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor ?? Colors.blueAccent,
        duration: duration ?? const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Formats a [DateTime] object into a readable string.
  /// Example: "Jan 1, 2023 10:30 AM"
  static String formatDateTime(DateTime dateTime) {
    return DateFormat.yMMMd().add_jm().format(dateTime);
  }

  /// Formats a [DateTime] object into a date string.
  /// Example: "Jan 1, 2023"
  static String formatDate(DateTime dateTime) {
    return DateFormat.yMMMd().format(dateTime);
  }

  /// Formats a duration into a readable string.
  /// Example: "1h 30m" or "30m 15s"
  static String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    if (duration.inHours > 0) {
      return "${duration.inHours}h ${twoDigitMinutes}m";
    }
    return "${twoDigitMinutes}m ${twoDigitSeconds}s";
  }

  /// Launches a URL in the default browser.
  static Future<void> launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      AppLogger.log('Could not launch $url', level: Level.error);
      showSnackBar('Could not launch URL: $url');
    }
  }

  /// Capitalizes the first letter of each word in a string.
  static String capitalizeEachWord(String text) {
    if (text.isEmpty) return text;
    return text.split(' ').map((word) {
      if (word.isEmpty) return '';
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }

  /// Capitalizes the first letter of a string.
  static String capitalizeFirst(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  /// Debounces a function call.
  /// This prevents a function from being called too frequently.
  static void debounce(
    VoidCallback func, {
    Duration duration = const Duration(milliseconds: 500),
  }) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(duration, func);
  }

  static Timer? _debounceTimer;

  /// Throttles a function call.
  /// This ensures a function is called at most once within a given duration.
  static VoidCallback throttle(
    VoidCallback func, {
    Duration duration = const Duration(milliseconds: 500),
  }) {
    bool canCall = true;
    return () {
      if (canCall) {
        canCall = false;
        func();
        Future.delayed(duration, () => canCall = true);
      }
    };
  }

  /// Safely converts a dynamic value to a string, handling nulls.
  static String safeToString(dynamic value, {String defaultValue = ''}) {
    return value?.toString() ?? defaultValue;
  }

  /// Safely converts a dynamic value to an int, handling nulls and invalid formats.
  static int safeToInt(dynamic value, {int defaultValue = 0}) {
    if (value == null) return defaultValue;
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? defaultValue;
    return defaultValue;
  }

  /// Safely converts a dynamic value to a double, handling nulls and invalid formats.
  static double safeToDouble(dynamic value, {double defaultValue = 0.0}) {
    if (value == null) return defaultValue;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? defaultValue;
    return defaultValue;
  }

  /// Safely converts a dynamic value to a bool, handling nulls and various string representations.
  static bool safeToBool(dynamic value, {bool defaultValue = false}) {
    if (value == null) return defaultValue;
    if (value is bool) return value;
    if (value is String) {
      return value.toLowerCase() == 'true' || value == '1';
    }
    if (value is int) return value == 1;
    return defaultValue;
  }
}
