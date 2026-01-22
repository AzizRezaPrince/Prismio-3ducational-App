import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_activity_model.freezed.dart';
part 'user_activity_model.g.dart';

/// Represents a general user activity in the application.
@freezed
class UserActivity with _$UserActivity {
  const factory UserActivity({
    required String id,
    required String userId,
    required ActivityType type,
    String? contentId, // ID of the content related to the activity (lesson, quiz, 3D model)
    String? description,
    @Default({}) Map<String, dynamic> details, // Additional context (e.g., 'score': 85, 'duration': 300)
    required DateTime timestamp,
  }) = _UserActivity;

  factory UserActivity.fromJson(Map<String, dynamic> json) => _$UserActivityFromJson(json);
}

/// Defines the types of user activities.
enum ActivityType {
  @JsonValue('lesson_started')
  lessonStarted,
  @JsonValue('lesson_completed')
  lessonCompleted,
  @JsonValue('quiz_started')
  quizStarted,
  @JsonValue('quiz_completed')
  quizCompleted,
  @JsonValue('model_viewed')
  modelViewed,
  @JsonValue('resource_downloaded')
  resourceDownloaded,
  @JsonValue('login')
  login,
  @JsonValue('logout')
  logout,
  @JsonValue('profile_update')
  profileUpdate,
  @JsonValue('subscription_change')
  subscriptionChange,
  @JsonValue('achievement_earned')
  achievementEarned,
  @JsonValue('class_enrollment')
  classEnrollment,
  @JsonValue('discussion_post')
  discussionPost,
  @JsonValue('event_registered')
  eventRegistered,
  @JsonValue('chat_message_sent')
  chatMessageSent,
}
