import 'dart:io';
import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';

import '../utils/logger.dart';

/// A service class for handling Firebase Storage operations.
class FirebaseStorageService {
  final FirebaseStorage _firebaseStorage = FirebaseStorage.instance;

  /// Uploads a file to Firebase Storage.
  /// Returns the download URL of the uploaded file.
  Future<String> uploadFile(String path, File file, {String? contentType}) async {
    try {
      final Reference ref = _firebaseStorage.ref().child(path);
      final UploadTask uploadTask = ref.putFile(file, SettableMetadata(contentType: contentType));
      final TaskSnapshot snapshot = await uploadTask;
      final String downloadUrl = await snapshot.ref.getDownloadURL();
      AppLogger.log('File uploaded to $path, URL: $downloadUrl', level: Level.info);
      return downloadUrl;
    } catch (e, st) {
      AppLogger.log('Error uploading file to $path: $e', level: Level.error, error: e, stackTrace: st);
      rethrow;
    }
  }

  /// Uploads a file from bytes to Firebase Storage (useful for web or in-memory files).
  /// Returns the download URL of the uploaded file.
  Future<String> uploadFileBytes(String path, Uint8List bytes, {String? contentType}) async {
    try {
      final Reference ref = _firebaseStorage.ref().child(path);
      final UploadTask uploadTask = ref.putData(bytes, SettableMetadata(contentType: contentType));
      final TaskSnapshot snapshot = await uploadTask;
      final String downloadUrl = await snapshot.ref.getDownloadURL();
      AppLogger.log('File (bytes) uploaded to $path, URL: $downloadUrl', level: Level.info);
      return downloadUrl;
    } catch (e, st) {
      AppLogger.log('Error uploading file (bytes) to $path: $e', level: Level.error, error: e, stackTrace: st);
      rethrow;
    }
  }

  /// Deletes a file from Firebase Storage using its download URL.
  Future<void> deleteFileByUrl(String fileUrl) async {
    try {
      final Reference ref = _firebaseStorage.refFromURL(fileUrl);
      await ref.delete();
      AppLogger.log('File deleted from Firebase Storage: $fileUrl', level: Level.info);
    } catch (e, st) {
      AppLogger.log('Error deleting file $fileUrl: $e', level: Level.error, error: e, stackTrace: st);
      rethrow;
    }
  }

  /// Deletes a file from Firebase Storage using its path.
  Future<void> deleteFileByPath(String path) async {
    try {
      final Reference ref = _firebaseStorage.ref().child(path);
      await ref.delete();
      AppLogger.log('File deleted from Firebase Storage: $path', level: Level.info);
    } catch (e, st) {
      AppLogger.log('Error deleting file by path $path: $e', level: Level.error, error: e, stackTrace: st);
      rethrow;
    }
  }

  /// Gets the download URL for a file at a given path.
  Future<String> getDownloadUrl(String path) async {
    try {
      final Reference ref = _firebaseStorage.ref().child(path);
      final String downloadUrl = await ref.getDownloadURL();
      AppLogger.log('Got download URL for $path: $downloadUrl', level: Level.debug);
      return downloadUrl;
    } catch (e, st) {
      AppLogger.log('Error getting download URL for $path: $e', level: Level.error, error: e, stackTrace: st);
      rethrow;
    }
  }
}
