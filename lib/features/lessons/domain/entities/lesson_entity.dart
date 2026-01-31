import 'package:equatable/equatable.dart';

/// Lesson entity representing educational content
class LessonEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String content;
  final String authorId;
  final String authorName;
  final String category;
  final List<String> tags;
  final String difficulty;
  final bool isPremium;
  final int durationMinutes;
  final String? thumbnailUrl;
  final List<String> modelIds;
  final int viewCount;
  final double rating;
  final int ratingCount;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDownloaded;
  final String? downloadUrl;

  // TTS and audio features
  final bool audioEnabled;
  final String? audioUrl; // Pre-generated audio file URL

  // File & Video attachments
  final List<Map<String, dynamic>> fileAttachments; // PDF, PPTX, DOCX, etc.
  final List<Map<String, dynamic>> videoAttachments; // MP4, AVI, MKV, etc.

  const LessonEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.authorId,
    required this.authorName,
    required this.category,
    this.tags = const [],
    this.difficulty = 'intermediate',
    this.isPremium = false,
    this.durationMinutes = 10,
    this.thumbnailUrl,
    this.modelIds = const [],
    this.viewCount = 0,
    this.rating = 0.0,
    this.ratingCount = 0,
    required this.createdAt,
    required this.updatedAt,
    this.isDownloaded = false,
    this.downloadUrl,
    this.audioEnabled = false,
    this.audioUrl,
    this.fileAttachments = const [],
    this.videoAttachments = const [],
  });

  /// Check if lesson has 3D models
  bool get has3DModels => modelIds.isNotEmpty;

  /// Check if lesson has audio available
  bool get hasAudio => audioEnabled && audioUrl != null;

  /// Check if lesson has file attachments
  bool get hasFileAttachments => fileAttachments.isNotEmpty;

  /// Check if lesson has video attachments
  bool get hasVideoAttachments => videoAttachments.isNotEmpty;

  /// Check if lesson has any attachments
  bool get hasAttachments => hasFileAttachments || hasVideoAttachments;

  /// Format duration as readable string
  String get formattedDuration {
    if (durationMinutes < 60) {
      return '$durationMinutes min';
    }
    final hours = durationMinutes ~/ 60;
    final mins = durationMinutes % 60;
    return mins > 0 ? '${hours}h ${mins}m' : '${hours}h';
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    content,
    authorId,
    authorName,
    category,
    tags,
    difficulty,
    isPremium,
    durationMinutes,
    thumbnailUrl,
    modelIds,
    viewCount,
    rating,
    ratingCount,
    createdAt,
    updatedAt,
    isDownloaded,
    downloadUrl,
    audioEnabled,
    audioUrl,
    fileAttachments,
    videoAttachments,
  ];
}

/// Lesson category enum
enum LessonCategory {
  networking('Networking', 'networking'),
  electronics('Electronics', 'electronics'),
  architecture('Computer Architecture', 'architecture'),
  operatingSystems('Operating Systems', 'os'),
  algorithms('Algorithms', 'algorithms'),
  databases('Databases', 'databases'),
  other('Other', 'other');

  final String displayName;
  final String value;
  const LessonCategory(this.displayName, this.value);

  static LessonCategory fromString(String value) {
    return LessonCategory.values.firstWhere(
      (category) => category.value == value,
      orElse: () => LessonCategory.other,
    );
  }
}

/// Lesson difficulty enum
enum LessonDifficulty {
  beginner('Beginner', 'beginner'),
  intermediate('Intermediate', 'intermediate'),
  advanced('Advanced', 'advanced');

  final String displayName;
  final String value;
  const LessonDifficulty(this.displayName, this.value);

  static LessonDifficulty fromString(String value) {
    return LessonDifficulty.values.firstWhere(
      (difficulty) => difficulty.value == value,
      orElse: () => LessonDifficulty.intermediate,
    );
  }
}
