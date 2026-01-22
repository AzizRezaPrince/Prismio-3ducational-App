import 'package:permission_handler/permission_handler.dart';

import '../generated/l10n.dart';
import 'app_utils.dart';
import 'logger.dart';

/// A utility class for requesting and checking various platform permissions.
class PermissionUtil {
  /// Requests storage permission (for Android).
  /// For iOS, photo library access handles similar cases.
  static Future<PermissionStatus> requestStoragePermission() async {
    final status = await Permission.storage.request();
    _handlePermissionStatus(status, 'Storage');
    return status;
  }

  /// Requests photos permission (for iOS/Android gallery access).
  static Future<PermissionStatus> requestPhotosPermission() async {
    final status = await Permission.photos.request();
    _handlePermissionStatus(status, 'Gallery');
    return status;
  }

  /// Requests camera permission.
  static Future<PermissionStatus> requestCameraPermission() async {
    final status = await Permission.camera.request();
    _handlePermissionStatus(status, 'Camera');
    return status;
  }

  /// Requests microphone permission.
  static Future<PermissionStatus> requestMicrophonePermission() async {
    final status = await Permission.microphone.request();
    _handlePermissionStatus(status, 'Microphone');
    return status;
  }

  /// Requests notification permission.
  static Future<PermissionStatus> requestNotificationPermission() async {
    final status = await Permission.notification.request();
    _handlePermissionStatus(status, 'Notifications');
    return status;
  }

  /// Requests location permission.
  static Future<PermissionStatus> requestLocationPermission() async {
    final status = await Permission.locationWhenInUse.request();
    _handlePermissionStatus(status, 'Location');
    return status;
  }

  /// Checks the current status of a given permission.
  static Future<PermissionStatus> checkPermission(Permission permission) async {
    return permission.status;
  }

  /// Handles the permission status and shows appropriate messages.
  static void _handlePermissionStatus(PermissionStatus status, String permissionName) {
    if (status.isPermanentlyDenied) {
      AppUtils.showSnackBar('$permissionName permission is permanently denied. Please enable it in settings.');
      openAppSettings(); // Prompt user to open settings
    } else if (status.isDenied) {
      AppUtils.showSnackBar('$permissionName permission was denied.');
    } else if (status.isLimited) {
      AppUtils.showSnackBar('$permissionName permission is limited.');
    } else if (status.isRestricted) {
      AppUtils.showSnackBar('$permissionName permission is restricted.');
    }
    AppLogger.log('$permissionName permission status: $status', level: Level.info);
  }

  /// Opens the app settings so the user can manually grant permissions.
  static Future<bool> openAppSettings() async {
    return await openAppSettings();
  }
}
