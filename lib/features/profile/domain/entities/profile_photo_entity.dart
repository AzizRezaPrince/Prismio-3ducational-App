import 'package:equatable/equatable.dart';

/// Entity representing a user's profile photo
class ProfilePhotoEntity extends Equatable {
  final String photoId;
  final String userId;
  final String storagePath;
  final String publicUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isPrimary;
  final String? title;
  final String? description;
  final int? fileSizeBytes;
  final String? mimeType;

  const ProfilePhotoEntity({
    required this.photoId,
    required this.userId,
    required this.storagePath,
    required this.publicUrl,
    required this.createdAt,
    required this.updatedAt,
    required this.isPrimary,
    this.title,
    this.description,
    this.fileSizeBytes,
    this.mimeType,
  });

  /// Create a copy with updated fields
  ProfilePhotoEntity copyWith({
    String? photoId,
    String? userId,
    String? storagePath,
    String? publicUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isPrimary,
    String? title,
    String? description,
    int? fileSizeBytes,
    String? mimeType,
  }) {
    return ProfilePhotoEntity(
      photoId: photoId ?? this.photoId,
      userId: userId ?? this.userId,
      storagePath: storagePath ?? this.storagePath,
      publicUrl: publicUrl ?? this.publicUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isPrimary: isPrimary ?? this.isPrimary,
      title: title ?? this.title,
      description: description ?? this.description,
      fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
      mimeType: mimeType ?? this.mimeType,
    );
  }

  @override
  List<Object?> get props => [
    photoId,
    userId,
    storagePath,
    publicUrl,
    createdAt,
    updatedAt,
    isPrimary,
    title,
    description,
    fileSizeBytes,
    mimeType,
  ];
}
