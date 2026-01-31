import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/profile_photo_entity.dart';

/// Abstract repository for profile photo operations
abstract class ProfilePhotoRepository {
  /// Upload a new profile photo
  ///
  /// Takes [photoPath] (local file path), [userId] (owner), optional [metadata]
  /// Returns the created [ProfilePhotoEntity] or [Failure]
  Future<Either<Failure, ProfilePhotoEntity>> uploadProfilePhoto({
    required String userId,
    required String photoPath,
    String? title,
    String? description,
  });

  /// Get all photos for a user
  ///
  /// Returns list of [ProfilePhotoEntity] for given [userId]
  Future<Either<Failure, List<ProfilePhotoEntity>>> getUserPhotos({
    required String userId,
  });

  /// Get a specific photo by ID (with authorization check)
  ///
  /// Returns [ProfilePhotoEntity] if authorized, otherwise [Failure]
  Future<Either<Failure, ProfilePhotoEntity>> getPhotoById({
    required String photoId,
    required String currentUserId,
  });

  /// Update photo metadata (title, description, isPrimary)
  ///
  /// Can only update own photos. Returns updated [ProfilePhotoEntity]
  Future<Either<Failure, ProfilePhotoEntity>> updatePhotoMetadata({
    required String photoId,
    required String userId,
    String? title,
    String? description,
    bool? isPrimary,
  });

  /// Delete a profile photo
  ///
  /// Removes both metadata and storage file. Can only delete own photos.
  /// Returns [Unit] on success or [Failure]
  Future<Either<Failure, Unit>> deleteProfilePhoto({
    required String photoId,
    required String userId,
  });

  /// Set a photo as the primary profile photo
  ///
  /// Automatically unsets previous primary. Can only set own photos.
  Future<Either<Failure, ProfilePhotoEntity>> setPrimaryPhoto({
    required String photoId,
    required String userId,
  });

  /// Get the primary profile photo for a user
  ///
  /// Returns the photo marked as primary, or [Failure]
  Future<Either<Failure, ProfilePhotoEntity>> getPrimaryPhoto({
    required String userId,
  });

  /// Delete all photos for a user (admin/account deletion)
  ///
  /// Removes all photos and storage files for the given user
  Future<Either<Failure, Unit>> deleteAllUserPhotos({required String userId});
}
