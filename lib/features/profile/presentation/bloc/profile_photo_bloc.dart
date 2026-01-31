import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/profile_photo_usecases.dart';
import '../bloc/profile_photo_event.dart';
import '../bloc/profile_photo_state.dart';

/// BLoC for managing profile photo operations
class ProfilePhotoBloc extends Bloc<ProfilePhotoEvent, ProfilePhotoState> {
  final UploadProfilePhoto uploadProfilePhoto;
  final GetUserPhotos getUserPhotos;
  final GetPhotoById getPhotoById;
  final UpdatePhotoMetadata updatePhotoMetadata;
  final DeleteProfilePhoto deleteProfilePhoto;
  final SetPrimaryPhoto setPrimaryPhoto;
  final GetPrimaryPhoto getPrimaryPhoto;

  ProfilePhotoBloc({
    required this.uploadProfilePhoto,
    required this.getUserPhotos,
    required this.getPhotoById,
    required this.updatePhotoMetadata,
    required this.deleteProfilePhoto,
    required this.setPrimaryPhoto,
    required this.getPrimaryPhoto,
  }) : super(const ProfilePhotoInitial()) {
    on<LoadUserPhotos>(_onLoadUserPhotos);
    on<UploadPhotoEvent>(_onUploadPhoto);
    on<UpdatePhotoMetadataEvent>(_onUpdatePhotoMetadata);
    on<DeletePhotoEvent>(_onDeletePhoto);
    on<SetPrimaryPhotoEvent>(_onSetPrimaryPhoto);
    on<GetPrimaryPhotoEvent>(_onGetPrimaryPhoto);
  }

  /// Handle loading user photos
  Future<void> _onLoadUserPhotos(
    LoadUserPhotos event,
    Emitter<ProfilePhotoState> emit,
  ) async {
    emit(const ProfilePhotoLoading(message: 'Loading photos...'));

    final result = await getUserPhotos(
      GetUserPhotosParams(userId: event.userId),
    );

    result.fold(
      (failure) => emit(ProfilePhotoError(message: failure.message)),
      (photos) {
        if (photos.isEmpty) {
          emit(const ProfilePhotoEmpty());
        } else {
          // Find primary photo
          final primaryPhoto = photos.firstWhere(
            (p) => p.isPrimary,
            orElse: () => photos.first,
          );
          emit(UserPhotosLoaded(photos: photos, primaryPhoto: primaryPhoto));
        }
      },
    );
  }

  /// Handle uploading a photo
  Future<void> _onUploadPhoto(
    UploadPhotoEvent event,
    Emitter<ProfilePhotoState> emit,
  ) async {
    emit(const ProfilePhotoLoading(message: 'Uploading photo...'));

    final result = await uploadProfilePhoto(
      UploadProfilePhotoParams(
        userId: event.userId,
        photoPath: event.photoPath,
        title: event.title,
        description: event.description,
      ),
    );

    result.fold(
      (failure) => emit(ProfilePhotoError(message: failure.message)),
      (photo) => emit(PhotoUploaded(photo: photo)),
    );
  }

  /// Handle updating photo metadata
  Future<void> _onUpdatePhotoMetadata(
    UpdatePhotoMetadataEvent event,
    Emitter<ProfilePhotoState> emit,
  ) async {
    emit(const ProfilePhotoLoading(message: 'Updating photo...'));

    final result = await updatePhotoMetadata(
      UpdatePhotoMetadataParams(
        photoId: event.photoId,
        userId: event.userId,
        title: event.title,
        description: event.description,
        isPrimary: event.isPrimary,
      ),
    );

    result.fold(
      (failure) => emit(ProfilePhotoError(message: failure.message)),
      (photo) => emit(PhotoMetadataUpdated(photo: photo)),
    );
  }

  /// Handle deleting a photo
  Future<void> _onDeletePhoto(
    DeletePhotoEvent event,
    Emitter<ProfilePhotoState> emit,
  ) async {
    emit(const ProfilePhotoLoading(message: 'Deleting photo...'));

    final result = await deleteProfilePhoto(
      DeleteProfilePhotoParams(photoId: event.photoId, userId: event.userId),
    );

    result.fold(
      (failure) => emit(ProfilePhotoError(message: failure.message)),
      (_) => emit(PhotoDeleted(photoId: event.photoId)),
    );
  }

  /// Handle setting primary photo
  Future<void> _onSetPrimaryPhoto(
    SetPrimaryPhotoEvent event,
    Emitter<ProfilePhotoState> emit,
  ) async {
    emit(const ProfilePhotoLoading(message: 'Setting primary photo...'));

    final result = await setPrimaryPhoto(
      SetPrimaryPhotoParams(photoId: event.photoId, userId: event.userId),
    );

    result.fold(
      (failure) => emit(ProfilePhotoError(message: failure.message)),
      (photo) => emit(PrimaryPhotoSet(photo: photo)),
    );
  }

  /// Handle getting primary photo
  Future<void> _onGetPrimaryPhoto(
    GetPrimaryPhotoEvent event,
    Emitter<ProfilePhotoState> emit,
  ) async {
    emit(const ProfilePhotoLoading(message: 'Loading primary photo...'));

    final result = await getPrimaryPhoto(
      GetPrimaryPhotoParams(userId: event.userId),
    );

    result.fold(
      (failure) => emit(const ProfilePhotoEmpty()),
      (photo) => emit(PrimaryPhotoLoaded(photo: photo)),
    );
  }
}
