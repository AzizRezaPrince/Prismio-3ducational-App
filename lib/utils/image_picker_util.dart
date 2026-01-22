import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import '../generated/l10n.dart';
import 'app_utils.dart'; // For showSnackBar, etc.
import 'logger.dart';
import 'permission_util.dart';

/// A utility class for picking images from the gallery or camera.
class ImagePickerUtil {
  static final ImagePicker _picker = ImagePicker();

  /// Picks a single image from the gallery.
  /// Returns the [File] object if successful, null otherwise.
  static Future<File?> pickImageFromGallery() async {
    final status = await PermissionUtil.requestPhotosPermission();
    if (!status.isGranted) {
      AppUtils.showSnackBar(S.current.galleryPermissionDenied);
      return null;
    }

    try {
      final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        return File(pickedFile.path);
      } else {
        AppLogger.log('Image picking cancelled from gallery.', level: Level.info);
        return null;
      }
    } catch (e, st) {
      AppLogger.log('Error picking image from gallery: $e', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.imagePickingError(e.toString()));
      return null;
    }
  }

  /// Takes a single image using the camera.
  /// Returns the [File] object if successful, null otherwise.
  static Future<File?> pickImageFromCamera() async {
    final status = await PermissionUtil.requestCameraPermission();
    if (!status.isGranted) {
      AppUtils.showSnackBar(S.current.cameraPermissionDenied);
      return null;
    }

    try {
      final XFile? pickedFile = await _picker.pickImage(source: ImageSource.camera);
      if (pickedFile != null) {
        return File(pickedFile.path);
      } else {
        AppLogger.log('Image capturing cancelled from camera.', level: Level.info);
        return null;
      }
    } catch (e, st) {
      AppLogger.log('Error capturing image from camera: $e', level: Level.error, error: e, stackTrace: st);
      AppUtils.showSnackBar(S.current.imagePickingError(e.toString()));
      return null;
    }
  }

  /// Allows the user to choose between gallery and camera.
  /// Returns the [File] object if successful, null otherwise.
  static Future<File?> pickImageWithSourceSelection(BuildContext context) async {
    return showModalBottomSheet<File?>(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: Text(S.current.gallery),
                onTap: () async {
                  Navigator.pop(bc, await pickImageFromGallery());
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: Text(S.current.camera),
                onTap: () async {
                  Navigator.pop(bc, await pickImageFromCamera());
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
