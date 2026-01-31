import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/lesson_entity.dart';

/// Lesson model for Firestore serialization
class LessonModel extends LessonEntity {
  const LessonModel({
    required super.id,
    required super.title,
    required super.description,
    required super.content,
    required super.authorId,
    required super.authorName,
    required super.category,
    super.tags,
    super.difficulty,
    super.isPremium,
    super.durationMinutes,
    super.thumbnailUrl,
    super.modelIds,
    super.viewCount,
    super.rating,
    super.ratingCount,
    required super.createdAt,
    required super.updatedAt,
    super.isDownloaded,
    super.downloadUrl,
  });

  /// Create from Firestore document
  factory LessonModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return LessonModel(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      content: data['content'] ?? '',
      authorId: data['authorId'] ?? '',
      authorName: data['authorName'] ?? '',
      category: data['category'] ?? 'other',
      tags: List<String>.from(data['tags'] ?? []),
      difficulty: data['difficulty'] ?? 'intermediate',
      isPremium: data['isPremium'] ?? false,
      durationMinutes: data['durationMinutes'] ?? 10,
      thumbnailUrl: data['thumbnailUrl'],
      modelIds: List<String>.from(data['modelIds'] ?? []),
      viewCount: data['viewCount'] ?? 0,
      rating: (data['rating'] ?? 0).toDouble(),
      ratingCount: data['ratingCount'] ?? 0,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      downloadUrl: data['downloadUrl'],
    );
  }

  /// Create from Map
  factory LessonModel.fromMap(Map<String, dynamic> map, {String? id}) {
    return LessonModel(
      id: id ?? map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      content: map['content'] ?? '',
      authorId: map['authorId'] ?? '',
      authorName: map['authorName'] ?? '',
      category: map['category'] ?? 'other',
      tags: List<String>.from(map['tags'] ?? []),
      difficulty: map['difficulty'] ?? 'intermediate',
      isPremium: map['isPremium'] ?? false,
      durationMinutes: map['durationMinutes'] ?? 10,
      thumbnailUrl: map['thumbnailUrl'],
      modelIds: List<String>.from(map['modelIds'] ?? []),
      viewCount: map['viewCount'] ?? 0,
      rating: (map['rating'] ?? 0).toDouble(),
      ratingCount: map['ratingCount'] ?? 0,
      createdAt: map['createdAt'] is Timestamp
          ? (map['createdAt'] as Timestamp).toDate()
          : DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
      updatedAt: map['updatedAt'] is Timestamp
          ? (map['updatedAt'] as Timestamp).toDate()
          : DateTime.tryParse(map['updatedAt'] ?? '') ?? DateTime.now(),
      isDownloaded: map['isDownloaded'] ?? false,
      downloadUrl: map['downloadUrl'],
    );
  }

  /// Create from entity
  factory LessonModel.fromEntity(LessonEntity entity) {
    return LessonModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      content: entity.content,
      authorId: entity.authorId,
      authorName: entity.authorName,
      category: entity.category,
      tags: entity.tags,
      difficulty: entity.difficulty,
      isPremium: entity.isPremium,
      durationMinutes: entity.durationMinutes,
      thumbnailUrl: entity.thumbnailUrl,
      modelIds: entity.modelIds,
      viewCount: entity.viewCount,
      rating: entity.rating,
      ratingCount: entity.ratingCount,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      isDownloaded: entity.isDownloaded,
      downloadUrl: entity.downloadUrl,
    );
  }

  /// Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'content': content,
      'authorId': authorId,
      'authorName': authorName,
      'category': category,
      'tags': tags,
      'difficulty': difficulty,
      'isPremium': isPremium,
      'durationMinutes': durationMinutes,
      'thumbnailUrl': thumbnailUrl,
      'modelIds': modelIds,
      'viewCount': viewCount,
      'rating': rating,
      'ratingCount': ratingCount,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'downloadUrl': downloadUrl,
    };
  }

  /// Copy with updated fields
  LessonModel copyWith({
    String? id,
    String? title,
    String? description,
    String? content,
    String? authorId,
    String? authorName,
    String? category,
    List<String>? tags,
    String? difficulty,
    bool? isPremium,
    int? durationMinutes,
    String? thumbnailUrl,
    List<String>? modelIds,
    int? viewCount,
    double? rating,
    int? ratingCount,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDownloaded,
    String? downloadUrl,
  }) {
    return LessonModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      content: content ?? this.content,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      category: category ?? this.category,
      tags: tags ?? this.tags,
      difficulty: difficulty ?? this.difficulty,
      isPremium: isPremium ?? this.isPremium,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      modelIds: modelIds ?? this.modelIds,
      viewCount: viewCount ?? this.viewCount,
      rating: rating ?? this.rating,
      ratingCount: ratingCount ?? this.ratingCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDownloaded: isDownloaded ?? this.isDownloaded,
      downloadUrl: downloadUrl ?? this.downloadUrl,
    );
  }
}
