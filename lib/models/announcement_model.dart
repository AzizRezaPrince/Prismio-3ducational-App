import 'package:freezed_annotation/freezed_annotation.dart';

part 'announcement_model.freezed.dart';
part 'announcement_model.g.dart';

/// Represents an announcement to be displayed to users.
@freezed
class Announcement with _$Announcement {
  const factory Announcement({
    required String id,
    required String title,
    required String content, // Can be markdown
    required String creatorId, // User ID of the admin/educator who created it
    @Default(AnnouncementTarget.all) AnnouncementTarget target, // Who should see this announcement
    DateTime? scheduledAt, // If for future
    DateTime? expiresAt, // If it should disappear
    DateTime? createdAt,
  }) = _Announcement;

  factory Announcement.fromJson(Map<String, dynamic> json) => _$AnnouncementFromJson(json);
}

/// Defines the target audience for an announcement.
enum AnnouncementTarget {
  @JsonValue('all')
  all,
  @JsonValue('students')
  students,
  @JsonValue('educators')
  educators,
  @JsonValue('premium_users')
  premiumUsers,
  @JsonValue('class')
  @FreezedUnionValue('class') // Use FreezedUnionValue for specific JSON values if different from enum name
  classTarget, // For a specific class ID
}
