import 'package:equatable/equatable.dart';

/// Events for ProfilePhotoBloc
abstract class ProfilePhotoEvent extends Equatable {
  const ProfilePhotoEvent();

  @override
  List<Object?> get props => [];
}

/// Load all photos for current user
class LoadUserPhotos extends ProfilePhotoEvent {
  final String userId;

  const LoadUserPhotos({required this.userId});

  @override
  List<Object?> get props => [userId];
}

/// Upload a new photo
class UploadPhotoEvent extends ProfilePhotoEvent {
  final String userId;
  final String photoPath;
  final String? title;
  final String? description;

  const UploadPhotoEvent({
    required this.userId,
    required this.photoPath,
    this.title,
    this.description,
  });

  @override
  List<Object?> get props => [userId, photoPath, title, description];
}

/// Update photo metadata
class UpdatePhotoMetadataEvent extends ProfilePhotoEvent {
  final String photoId;
  final String userId;
  final String? title;
  final String? description;
  final bool? isPrimary;

  const UpdatePhotoMetadataEvent({
    required this.photoId,
    required this.userId,
    this.title,
    this.description,
    this.isPrimary,
  });

  @override
  List<Object?> get props => [photoId, userId, title, description, isPrimary];
}

/// Delete a profile photo
class DeletePhotoEvent extends ProfilePhotoEvent {
  final String photoId;
  final String userId;

  const DeletePhotoEvent({required this.photoId, required this.userId});

  @override
  List<Object?> get props => [photoId, userId];
}

/// Set photo as primary
class SetPrimaryPhotoEvent extends ProfilePhotoEvent {
  final String photoId;
  final String userId;

  const SetPrimaryPhotoEvent({required this.photoId, required this.userId});

  @override
  List<Object?> get props => [photoId, userId];
}

/// Get primary profile photo
class GetPrimaryPhotoEvent extends ProfilePhotoEvent {
  final String userId;

  const GetPrimaryPhotoEvent({required this.userId});

  @override
  List<Object?> get props => [userId];
}
