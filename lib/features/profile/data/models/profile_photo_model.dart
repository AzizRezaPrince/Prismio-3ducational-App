import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/profile_photo_entity.dart';

/// Model for profile photo data (Firestore serialization)
class ProfilePhotoModel extends ProfilePhotoEntity {
  const ProfilePhotoModel({
    required super.photoId,
    required super.userId,
    required super.storagePath,
    required super.publicUrl,
    required super.createdAt,
    required super.updatedAt,
    required super.isPrimary,
    super.title,
    super.description,
    super.fileSizeBytes,
    super.mimeType,
  });

  /// Create from Firestore document
  factory ProfilePhotoModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ProfilePhotoModel(
      photoId: doc.id,
      userId: data['userId'] ?? '',
      storagePath: data['storagePath'] ?? '',
      publicUrl: data['publicUrl'] ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isPrimary: data['isPrimary'] ?? false,
      title: data['title'],
      description: data['description'],
      fileSizeBytes: data['fileSizeBytes'],
      mimeType: data['mimeType'],
    );
  }

  /// Create from Map
  factory ProfilePhotoModel.fromMap(Map<String, dynamic> map, {String? id}) {
    return ProfilePhotoModel(
      photoId: id ?? map['photoId'] ?? '',
      userId: map['userId'] ?? '',
      storagePath: map['storagePath'] ?? '',
      publicUrl: map['publicUrl'] ?? '',
      createdAt: map['createdAt'] is Timestamp
          ? (map['createdAt'] as Timestamp).toDate()
          : DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
      updatedAt: map['updatedAt'] is Timestamp
          ? (map['updatedAt'] as Timestamp).toDate()
          : DateTime.tryParse(map['updatedAt'] ?? '') ?? DateTime.now(),
      isPrimary: map['isPrimary'] ?? false,
      title: map['title'],
      description: map['description'],
      fileSizeBytes: map['fileSizeBytes'],
      mimeType: map['mimeType'],
    );
  }

  /// Create from entity
  factory ProfilePhotoModel.fromEntity(ProfilePhotoEntity entity) {
    return ProfilePhotoModel(
      photoId: entity.photoId,
      userId: entity.userId,
      storagePath: entity.storagePath,
      publicUrl: entity.publicUrl,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      isPrimary: entity.isPrimary,
      title: entity.title,
      description: entity.description,
      fileSizeBytes: entity.fileSizeBytes,
      mimeType: entity.mimeType,
    );
  }

  /// Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'storagePath': storagePath,
      'publicUrl': publicUrl,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'isPrimary': isPrimary,
      'title': title,
      'description': description,
      'fileSizeBytes': fileSizeBytes,
      'mimeType': mimeType,
    };
  }

  /// Copy with updated fields
  @override
  ProfilePhotoModel copyWith({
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
    return ProfilePhotoModel(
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
}
