import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

/// Represents an in-app notification for a user.
@freezed
class NotificationModel with _$NotificationModel {
  const factory NotificationModel({
    required String id,
    required String userId,
    required String title,
    required String body,
    required NotificationType type,
    @Default(false) bool isRead,
    String? imageUrl,
    String? deepLink, // Deeplink to navigate to when notification is tapped
    DateTime? createdAt,
  }) = _NotificationModel;

  factory NotificationModel.fromJson(Map<String, dynamic> json) => _$NotificationModelFromJson(json);
}

/// Defines the types of notifications.
enum NotificationType {
  @JsonValue('announcement')
  announcement,
  @JsonValue('assignment')
  assignment,
  @JsonValue('quiz_result')
  quizResult,
  @JsonValue('new_content')
  newContent,
  @JsonValue('progress_update')
  progressUpdate,
  @JsonValue('system_alert')
  systemAlert,
  @JsonValue('chat_message')
  chatMessage,
  @JsonValue('event_reminder')
  eventReminder,
}
