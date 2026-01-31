import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/profile_photo_entity.dart';
import '../../domain/repositories/profile_photo_repository.dart';
import '../datasources/profile_photo_data_source.dart';

/// Implementation of ProfilePhotoRepository
class ProfilePhotoRepositoryImpl implements ProfilePhotoRepository {
  final ProfilePhotoDataSource dataSource;
  final NetworkInfo networkInfo;

  ProfilePhotoRepositoryImpl({
    required this.dataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, ProfilePhotoEntity>> uploadProfilePhoto({
    required String userId,
    required String photoPath,
    String? title,
    String? description,
  }) async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final result = await dataSource.uploadProfilePhoto(
        userId: userId,
        photoPath: photoPath,
        title: title,
        description: description,
      );

      return Right(result);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ProfilePhotoEntity>>> getUserPhotos({
    required String userId,
  }) async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final results = await dataSource.getUserPhotos(userId: userId);
      return Right(results);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProfilePhotoEntity>> getPhotoById({
    required String photoId,
    required String currentUserId,
  }) async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final photo = await dataSource.getPhotoById(photoId: photoId);

      // Authorization check: user can only access their own photos
      if (photo.userId != currentUserId) {
        return Left(
          AuthFailure(message: 'Unauthorized access to photo', code: '403'),
        );
      }

      return Right(photo);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProfilePhotoEntity>> updatePhotoMetadata({
    required String photoId,
    required String userId,
    String? title,
    String? description,
    bool? isPrimary,
  }) async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      // First fetch to check authorization
      final photo = await dataSource.getPhotoById(photoId: photoId);
      if (photo.userId != userId) {
        return Left(
          AuthFailure(message: 'Unauthorized access to photo', code: '403'),
        );
      }

      final result = await dataSource.updatePhotoMetadata(
        photoId: photoId,
        title: title,
        description: description,
        isPrimary: isPrimary,
      );

      return Right(result);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteProfilePhoto({
    required String photoId,
    required String userId,
  }) async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      // Authorization check
      final photo = await dataSource.getPhotoById(photoId: photoId);
      if (photo.userId != userId) {
        return Left(
          AuthFailure(message: 'Unauthorized access to photo', code: '403'),
        );
      }

      await dataSource.deleteProfilePhoto(
        photoId: photoId,
        storagePath: photo.storagePath,
      );

      return const Right(unit);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProfilePhotoEntity>> setPrimaryPhoto({
    required String photoId,
    required String userId,
  }) async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      // Authorization check
      final photo = await dataSource.getPhotoById(photoId: photoId);
      if (photo.userId != userId) {
        return Left(
          AuthFailure(message: 'Unauthorized access to photo', code: '403'),
        );
      }

      final result = await dataSource.setPrimaryPhoto(
        photoId: photoId,
        userId: userId,
      );

      return Right(result);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProfilePhotoEntity>> getPrimaryPhoto({
    required String userId,
  }) async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final result = await dataSource.getPrimaryPhoto(userId: userId);
      if (result == null) {
        return Left(NotFoundFailure(message: 'No primary photo set'));
      }

      return Right(result);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteAllUserPhotos({
    required String userId,
  }) async {
    try {
      if (!await networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      await dataSource.deleteAllUserPhotos(userId: userId);
      return const Right(unit);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }
}
