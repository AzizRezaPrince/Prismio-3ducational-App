import 'package:freezed_annotation/freezed_annotation.dart';

part 'feedback_model.freezed.dart';
part 'feedback_model.g.dart';

/// Represents user feedback submitted to the application.
@freezed
class FeedbackModel with _$FeedbackModel {
  const factory FeedbackModel({
    required String id,
    required String userId,
    required String subject,
    required String message,
    @Default(FeedbackStatus.pending) FeedbackStatus status,
    DateTime? submittedAt,
    DateTime? resolvedAt,
    String? adminResponse,
  }) = _FeedbackModel;

  factory FeedbackModel.fromJson(Map<String, dynamic> json) => _$FeedbackModelFromJson(json);
}

/// Defines the status of a feedback submission.
enum FeedbackStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('in_review')
  inReview,
  @JsonValue('resolved')
  resolved,
  @JsonValue('archived')
  archived,
}
