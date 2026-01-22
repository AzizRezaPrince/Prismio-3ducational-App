import 'package:freezed_annotation/freezed_annotation.dart';

part 'achievement_model.freezed.dart';
part 'achievement_model.g.dart';

/// Represents an achievement that users can earn.
@freezed
class Achievement with _$Achievement {
  const factory Achievement({
    required String id,
    required String name,
    required String description,
    required String iconUrl, // URL to the achievement icon
    required AchievementType type,
    @Default(0) int threshold, // e.g., 5 lessons completed, 100 points
    @Default(0) int pointsAwarded,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Achievement;

  factory Achievement.fromJson(Map<String, dynamic> json) => _$AchievementFromJson(json);
}

/// Defines the types of achievements.
enum AchievementType {
  @JsonValue('lesson_completion')
  lessonCompletion,
  @JsonValue('quiz_mastery')
  quizMastery,
  @JsonValue('total_points')
  totalPoints,
  @JsonValue('streak')
  streak,
  @JsonValue('first_login')
  firstLogin,
  @JsonValue('custom')
  custom,
}
