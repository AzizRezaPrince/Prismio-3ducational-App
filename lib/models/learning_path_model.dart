import 'package:freezed_annotation/freezed_annotation.dart';

part 'learning_path_model.freezed.dart';
part 'learning_path_model.g.dart';

/// Represents a structured learning path composed of lessons and quizzes.
@freezed
class LearningPath with _$LearningPath {
  const factory LearningPath({
    required String id,
    required String title,
    required String description,
    required List<LearningPathContent> content, // Ordered list of lessons/quizzes
    String? thumbnailUrl,
    @Default([]) List<String> categories,
    @Default([]) List<String> tags,
    @Default(false) bool isPremium,
    @Default(0) int pointsAwarded,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _LearningPath;

  factory LearningPath.fromJson(Map<String, dynamic> json) => _$LearningPathFromJson(json);
}

/// Represents a single content item within a learning path.
@freezed
class LearningPathContent with _$LearningPathContent {
  const factory LearningPathContent({
    required String contentId, // ID of the lesson or quiz
    required LearningPathContentType contentType,
    required int order, // Order in the path
  }) = _LearningPathContent;

  factory LearningPathContent.fromJson(Map<String, dynamic> json) => _$LearningPathContentFromJson(json);
}

/// Defines the types of content allowed in a learning path.
enum LearningPathContentType {
  @JsonValue('lesson')
  lesson,
  @JsonValue('quiz')
  quiz,
}
