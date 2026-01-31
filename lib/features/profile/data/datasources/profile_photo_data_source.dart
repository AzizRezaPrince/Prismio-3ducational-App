import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';
import '../models/profile_photo_model.dart';

/// Abstract data source for profile photo operations
abstract class ProfilePhotoDataSource {
  /// Upload photo file to storage and create metadata in Firestore
  Future<ProfilePhotoModel> uploadProfilePhoto({
    required String userId,
    required String photoPath,
    String? title,
    String? description,
  });

  /// Get all photos for a user
  Future<List<ProfilePhotoModel>> getUserPhotos({required String userId});

  /// Get a specific photo
  Future<ProfilePhotoModel> getPhotoById({required String photoId});

  /// Update photo metadata
  Future<ProfilePhotoModel> updatePhotoMetadata({
    required String photoId,
    String? title,
    String? description,
    bool? isPrimary,
  });

  /// Delete a photo (metadata and storage)
  Future<void> deleteProfilePhoto({
    required String photoId,
    required String storagePath,
  });

  /// Get primary photo for user
  Future<ProfilePhotoModel?> getPrimaryPhoto({required String userId});

  /// Set photo as primary (updates metadata)
  Future<ProfilePhotoModel> setPrimaryPhoto({
    required String photoId,
    required String userId,
  });

  /// Delete all photos for user
  Future<void> deleteAllUserPhotos({required String userId});
}

/// Implementation of ProfilePhotoDataSource using Firebase
class ProfilePhotoDataSourceImpl implements ProfilePhotoDataSource {
  final FirebaseFirestore firestore;
  final FirebaseStorage storage;

  ProfilePhotoDataSourceImpl({required this.firestore, required this.storage});

  CollectionReference _getUserPhotosCollection(String userId) =>
      firestore.collection('users').doc(userId).collection('profilePhotos');

  @override
  Future<ProfilePhotoModel> uploadProfilePhoto({
    required String userId,
    required String photoPath,
    String? title,
    String? description,
  }) async {
    try {
      final photoId = const Uuid().v4();
      final file = File(photoPath);

      if (!await file.exists()) {
        throw Exception('Photo file not found');
      }

      // Validate file type and size
      final extension = photoPath.split('.').last.toLowerCase();
      _validatePhotoFile(extension, await file.length());

      // Upload to storage: users/{userId}/photos/{photoId}
      final storagePath = 'users/$userId/photos/$photoId';
      final storageRef = storage.ref(storagePath);

      final uploadTask = await storageRef.putFile(
        file,
        SettableMetadata(
          contentType: _getMimeType(extension),
          customMetadata: {'userId': userId, 'photoId': photoId},
        ),
      );

      if (uploadTask.state != TaskState.success) {
        throw Exception('Photo upload failed');
      }

      // Get public URL (through signed URL or direct access based on rules)
      final publicUrl = await storageRef.getDownloadURL();

      // Create metadata document in Firestore
      final now = DateTime.now();
      final photoData = {
        'userId': userId,
        'storagePath': storagePath,
        'publicUrl': publicUrl,
        'createdAt': Timestamp.fromDate(now),
        'updatedAt': Timestamp.fromDate(now),
        'isPrimary': false,
        'title': title,
        'description': description,
        'fileSizeBytes': uploadTask.totalBytes,
        'mimeType': _getMimeType(extension),
      };

      await _getUserPhotosCollection(userId).doc(photoId).set(photoData);

      return ProfilePhotoModel.fromMap({
        ...photoData,
        'photoId': photoId,
      }, id: photoId);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<ProfilePhotoModel>> getUserPhotos({
    required String userId,
  }) async {
    try {
      final snapshot = await _getUserPhotosCollection(
        userId,
      ).orderBy('createdAt', descending: true).get();

      return snapshot.docs
          .map((doc) => ProfilePhotoModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ProfilePhotoModel> getPhotoById({required String photoId}) async {
    try {
      // Note: In production, you'd need to verify authorization
      // This method should only be called after authorization check
      final snapshot = await firestore
          .collectionGroup('profilePhotos')
          .where(FieldPath.documentId, isEqualTo: photoId)
          .limit(1)
          .get();

      if (snapshot.docs.isEmpty) {
        throw Exception('Photo not found');
      }

      return ProfilePhotoModel.fromFirestore(snapshot.docs.first);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ProfilePhotoModel> updatePhotoMetadata({
    required String photoId,
    String? title,
    String? description,
    bool? isPrimary,
  }) async {
    try {
      // Find the photo first to get userId
      final photo = await getPhotoById(photoId: photoId);

      final updateData = <String, dynamic>{'updatedAt': Timestamp.now()};

      if (title != null) updateData['title'] = title;
      if (description != null) updateData['description'] = description;

      if (isPrimary != null && isPrimary) {
        // Unset previous primary
        await _getUserPhotosCollection(
          photo.userId,
        ).where('isPrimary', isEqualTo: true).get().then((snapshot) {
          for (var doc in snapshot.docs) {
            doc.reference.update({'isPrimary': false});
          }
        });
        updateData['isPrimary'] = true;
      } else if (isPrimary == false) {
        updateData['isPrimary'] = false;
      }

      await _getUserPhotosCollection(
        photo.userId,
      ).doc(photoId).update(updateData);

      return photo.copyWith(
        title: title ?? photo.title,
        description: description ?? photo.description,
        isPrimary: isPrimary ?? photo.isPrimary,
        updatedAt: DateTime.now(),
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> deleteProfilePhoto({
    required String photoId,
    required String storagePath,
  }) async {
    try {
      // Find photo to get userId
      final photo = await getPhotoById(photoId: photoId);

      // Delete from storage
      try {
        await storage.ref(storagePath).delete();
      } catch (e) {
        // Log error but continue with metadata deletion
        print('Storage deletion error: $e');
      }

      // Delete metadata
      await _getUserPhotosCollection(photo.userId).doc(photoId).delete();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ProfilePhotoModel?> getPrimaryPhoto({required String userId}) async {
    try {
      final snapshot = await _getUserPhotosCollection(
        userId,
      ).where('isPrimary', isEqualTo: true).limit(1).get();

      if (snapshot.docs.isEmpty) {
        return null;
      }

      return ProfilePhotoModel.fromFirestore(snapshot.docs.first);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ProfilePhotoModel> setPrimaryPhoto({
    required String photoId,
    required String userId,
  }) async {
    try {
      // Unset all other primary photos
      await _getUserPhotosCollection(
        userId,
      ).where('isPrimary', isEqualTo: true).get().then((snapshot) {
        for (var doc in snapshot.docs) {
          doc.reference.update({'isPrimary': false});
        }
      });

      // Set this as primary
      final updateData = {'isPrimary': true, 'updatedAt': Timestamp.now()};

      await _getUserPhotosCollection(userId).doc(photoId).update(updateData);

      // Fetch and return updated photo
      final snapshot = await _getUserPhotosCollection(
        userId,
      ).doc(photoId).get();

      return ProfilePhotoModel.fromFirestore(snapshot);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> deleteAllUserPhotos({required String userId}) async {
    try {
      final photosSnapshot = await _getUserPhotosCollection(userId).get();

      for (var doc in photosSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final storagePath = data['storagePath'] ?? '';

        // Delete from storage
        if (storagePath.isNotEmpty) {
          try {
            await storage.ref(storagePath).delete();
          } catch (e) {
            print('Storage deletion error for $storagePath: $e');
          }
        }

        // Delete metadata
        await doc.reference.delete();
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Validate photo file type and size
  void _validatePhotoFile(String extension, int fileSize) {
    const maxFileSize = 5 * 1024 * 1024; // 5 MB
    const allowedExtensions = ['jpg', 'jpeg', 'png', 'gif', 'webp'];

    if (!allowedExtensions.contains(extension.toLowerCase())) {
      throw Exception(
        'Invalid file type. Allowed: ${allowedExtensions.join(', ')}',
      );
    }

    if (fileSize > maxFileSize) {
      throw Exception('File size exceeds 5 MB limit');
    }
  }

  /// Get MIME type for file extension
  String _getMimeType(String extension) {
    const mimeTypes = {
      'jpg': 'image/jpeg',
      'jpeg': 'image/jpeg',
      'png': 'image/png',
      'gif': 'image/gif',
      'webp': 'image/webp',
    };
    return mimeTypes[extension.toLowerCase()] ?? 'image/jpeg';
  }
}
