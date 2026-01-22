import 'package:freezed_annotation/freezed_annotation.dart';

part 'discussion_topic_model.freezed.dart';
part 'discussion_topic_model.g.dart';

/// Represents a discussion topic in the forum.
@freezed
class DiscussionTopic with _$DiscussionTopic {
  const factory DiscussionTopic({
    required String id,
    required String title,
    required String description,
    required String creatorId,
    @Default(0) int postCount,
    @Default(0) int viewCount,
    @Default([]) List<String> tags,
    DateTime? createdAt,
    DateTime? lastActivityAt,
    String? lastActivityUserId,
  }) = _DiscussionTopic;

  factory DiscussionTopic.fromJson(Map<String, dynamic> json) => _$DiscussionTopicFromJson(json);
}
