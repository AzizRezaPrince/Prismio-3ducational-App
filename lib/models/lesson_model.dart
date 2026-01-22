import 'package:freezed_annotation/freezed_annotation.dart';

part 'lesson_model.freezed.dart';
part 'lesson_model.g.dart';

/// Represents a lesson in the application.
@freezed
class Lesson with _$Lesson {
  const factory Lesson({
    required String id,
    required String title,
    required String description,
    @Default([]) List<LessonContentBlock> content,
    String? thumbnailUrl,
    String? videoUrl,
    @Default([]) List<String> categories,
    @Default([]) List<String> tags,
    @Default(0) int durationMinutes,
    @Default(0) int pointsAwarded,
    @Default(false) bool isPremium,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Lesson;

  factory Lesson.fromJson(Map<String, dynamic> json) => _$LessonFromJson(json);
}

/// Represents a block of content within a lesson.
@freezed
class LessonContentBlock with _$LessonContentBlock {
  const factory LessonContentBlock({
    required LessonContentType type,
    required String value, // Text, URL to image/video, 3D model ID
    String? caption, // Optional caption for images/videos/3D models
    String? markdownContent, // For markdown text blocks
  }) = _LessonContentBlock;

  factory LessonContentBlock.fromJson(Map<String, dynamic> json) => _$LessonContentBlockFromJson(json);
}

/// Defines the types of content blocks allowed in a lesson.
enum LessonContentType {
  @JsonValue('text')
  text,
  @JsonValue('image')
  image,
  @JsonValue('video')
  video,
  @JsonValue('three_d_model')
  threeDModel, // Refers to a ThreeDModel ID
  @JsonValue('quiz_link')
  quizLink, // Link to a quiz ID
  @JsonValue('markdown')
  markdown,
}
