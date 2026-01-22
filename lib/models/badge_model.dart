import 'package:freezed_annotation/freezed_annotation.dart';

part 'badge_model.freezed.dart';
part 'badge_model.g.dart';

/// Represents a badge that users can earn, similar to achievements but often visual.
@freezed
class Badge with _$Badge {
  const factory Badge({
    required String id,
    required String name,
    required String description,
    required String imageUrl, // URL to the badge image
    @Default(false) bool isSecret, // If badge is hidden until earned
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Badge;

  factory Badge.fromJson(Map<String, dynamic> json) => _$BadgeFromJson(json);
}
