import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_review_model.freezed.dart';
part 'app_review_model.g.dart';

/// Represents a user's review of the application.
@freezed
class AppReview with _$AppReview {
  const factory AppReview({
    required String id,
    required String userId,
    required double rating, // 1.0 to 5.0
    String? reviewText,
    DateTime? submittedAt,
    String? appVersion,
    String? deviceModel,
    @Default(false) bool isPublic, // If the review is visible to other users
    String? adminResponse,
    DateTime? adminResponseAt,
  }) = _AppReview;

  factory AppReview.fromJson(Map<String, dynamic> json) => _$AppReviewFromJson(json);
}
