import 'package:freezed_annotation/freezed_annotation.dart';

part 'discussion_post_model.freezed.dart';
part 'discussion_post_model.g.dart';

/// Represents a post within a discussion topic.
@freezed
class DiscussionPost with _$DiscussionPost {
  const factory DiscussionPost({
    required String id,
    required String topicId,
    required String creatorId,
    required String content,
    String? parentPostId, // For replies
    @Default(0) int likeCount,
    @Default(0) int replyCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _DiscussionPost;

  factory DiscussionPost.fromJson(Map<String, dynamic> json) => _$DiscussionPostFromJson(json);
}
