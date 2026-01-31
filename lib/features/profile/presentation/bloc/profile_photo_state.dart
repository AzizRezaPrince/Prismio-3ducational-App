import 'package:equatable/equatable.dart';
import '../../domain/entities/profile_photo_entity.dart';

/// States for ProfilePhotoBloc
abstract class ProfilePhotoState extends Equatable {
  const ProfilePhotoState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class ProfilePhotoInitial extends ProfilePhotoState {
  const ProfilePhotoInitial();
}

/// Loading state - photos are being fetched/uploaded
class ProfilePhotoLoading extends ProfilePhotoState {
  final String? message;

  const ProfilePhotoLoading({this.message});

  @override
  List<Object?> get props => [message];
}

/// Success state - photos loaded
class UserPhotosLoaded extends ProfilePhotoState {
  final List<ProfilePhotoEntity> photos;
  final ProfilePhotoEntity? primaryPhoto;

  const UserPhotosLoaded({required this.photos, this.primaryPhoto});

  @override
  List<Object?> get props => [photos, primaryPhoto];
}

/// Success state - photo uploaded
class PhotoUploaded extends ProfilePhotoState {
  final ProfilePhotoEntity photo;

  const PhotoUploaded({required this.photo});

  @override
  List<Object?> get props => [photo];
}

/// Success state - photo metadata updated
class PhotoMetadataUpdated extends ProfilePhotoState {
  final ProfilePhotoEntity photo;

  const PhotoMetadataUpdated({required this.photo});

  @override
  List<Object?> get props => [photo];
}

/// Success state - photo deleted
class PhotoDeleted extends ProfilePhotoState {
  final String photoId;

  const PhotoDeleted({required this.photoId});

  @override
  List<Object?> get props => [photoId];
}

/// Success state - primary photo set
class PrimaryPhotoSet extends ProfilePhotoState {
  final ProfilePhotoEntity photo;

  const PrimaryPhotoSet({required this.photo});

  @override
  List<Object?> get props => [photo];
}

/// Success state - primary photo retrieved
class PrimaryPhotoLoaded extends ProfilePhotoState {
  final ProfilePhotoEntity photo;

  const PrimaryPhotoLoaded({required this.photo});

  @override
  List<Object?> get props => [photo];
}

/// Error state
class ProfilePhotoError extends ProfilePhotoState {
  final String message;
  final String? code;

  const ProfilePhotoError({required this.message, this.code});

  @override
  List<Object?> get props => [message, code];
}

/// Empty state - no photos uploaded
class ProfilePhotoEmpty extends ProfilePhotoState {
  const ProfilePhotoEmpty();
}
