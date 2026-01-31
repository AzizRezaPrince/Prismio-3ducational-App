import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/profile_photo_entity.dart';
import '../repositories/profile_photo_repository.dart';

/// Use case: Upload a new profile photo
class UploadProfilePhoto
    implements UseCase<ProfilePhotoEntity, UploadProfilePhotoParams> {
  final ProfilePhotoRepository repository;

  UploadProfilePhoto(this.repository);

  @override
  Future<Either<Failure, ProfilePhotoEntity>> call(
    UploadProfilePhotoParams params,
  ) {
    return repository.uploadProfilePhoto(
      userId: params.userId,
      photoPath: params.photoPath,
      title: params.title,
      description: params.description,
    );
  }
}

class UploadProfilePhotoParams {
  final String userId;
  final String photoPath;
  final String? title;
  final String? description;

  UploadProfilePhotoParams({
    required this.userId,
    required this.photoPath,
    this.title,
    this.description,
  });
}

/// Use case: Get all photos for a user
class GetUserPhotos
    implements UseCase<List<ProfilePhotoEntity>, GetUserPhotosParams> {
  final ProfilePhotoRepository repository;

  GetUserPhotos(this.repository);

  @override
  Future<Either<Failure, List<ProfilePhotoEntity>>> call(
    GetUserPhotosParams params,
  ) {
    return repository.getUserPhotos(userId: params.userId);
  }
}

class GetUserPhotosParams {
  final String userId;

  GetUserPhotosParams({required this.userId});
}

/// Use case: Get a specific photo
class GetPhotoById implements UseCase<ProfilePhotoEntity, GetPhotoByIdParams> {
  final ProfilePhotoRepository repository;

  GetPhotoById(this.repository);

  @override
  Future<Either<Failure, ProfilePhotoEntity>> call(GetPhotoByIdParams params) {
    return repository.getPhotoById(
      photoId: params.photoId,
      currentUserId: params.currentUserId,
    );
  }
}

class GetPhotoByIdParams {
  final String photoId;
  final String currentUserId;

  GetPhotoByIdParams({required this.photoId, required this.currentUserId});
}

/// Use case: Update photo metadata
class UpdatePhotoMetadata
    implements UseCase<ProfilePhotoEntity, UpdatePhotoMetadataParams> {
  final ProfilePhotoRepository repository;

  UpdatePhotoMetadata(this.repository);

  @override
  Future<Either<Failure, ProfilePhotoEntity>> call(
    UpdatePhotoMetadataParams params,
  ) {
    return repository.updatePhotoMetadata(
      photoId: params.photoId,
      userId: params.userId,
      title: params.title,
      description: params.description,
      isPrimary: params.isPrimary,
    );
  }
}

class UpdatePhotoMetadataParams {
  final String photoId;
  final String userId;
  final String? title;
  final String? description;
  final bool? isPrimary;

  UpdatePhotoMetadataParams({
    required this.photoId,
    required this.userId,
    this.title,
    this.description,
    this.isPrimary,
  });
}

/// Use case: Delete a profile photo
class DeleteProfilePhoto implements UseCase<Unit, DeleteProfilePhotoParams> {
  final ProfilePhotoRepository repository;

  DeleteProfilePhoto(this.repository);

  @override
  Future<Either<Failure, Unit>> call(DeleteProfilePhotoParams params) {
    return repository.deleteProfilePhoto(
      photoId: params.photoId,
      userId: params.userId,
    );
  }
}

class DeleteProfilePhotoParams {
  final String photoId;
  final String userId;

  DeleteProfilePhotoParams({required this.photoId, required this.userId});
}

/// Use case: Set photo as primary
class SetPrimaryPhoto
    implements UseCase<ProfilePhotoEntity, SetPrimaryPhotoParams> {
  final ProfilePhotoRepository repository;

  SetPrimaryPhoto(this.repository);

  @override
  Future<Either<Failure, ProfilePhotoEntity>> call(
    SetPrimaryPhotoParams params,
  ) {
    return repository.setPrimaryPhoto(
      photoId: params.photoId,
      userId: params.userId,
    );
  }
}

class SetPrimaryPhotoParams {
  final String photoId;
  final String userId;

  SetPrimaryPhotoParams({required this.photoId, required this.userId});
}

/// Use case: Get primary profile photo
class GetPrimaryPhoto
    implements UseCase<ProfilePhotoEntity, GetPrimaryPhotoParams> {
  final ProfilePhotoRepository repository;

  GetPrimaryPhoto(this.repository);

  @override
  Future<Either<Failure, ProfilePhotoEntity>> call(
    GetPrimaryPhotoParams params,
  ) {
    return repository.getPrimaryPhoto(userId: params.userId);
  }
}

class GetPrimaryPhotoParams {
  final String userId;

  GetPrimaryPhotoParams({required this.userId});
}

/// Use case: Delete all user photos
class DeleteAllUserPhotos implements UseCase<Unit, DeleteAllUserPhotosParams> {
  final ProfilePhotoRepository repository;

  DeleteAllUserPhotos(this.repository);

  @override
  Future<Either<Failure, Unit>> call(DeleteAllUserPhotosParams params) {
    return repository.deleteAllUserPhotos(userId: params.userId);
  }
}

class DeleteAllUserPhotosParams {
  final String userId;

  DeleteAllUserPhotosParams({required this.userId});
}
