import 'package:freezed_annotation/freezed_annotation.dart';

part 'content_category_model.freezed.dart';
part 'content_category_model.g.dart';

/// Represents a category for organizing content (lessons, quizzes, 3D models).
@freezed
class ContentCategory with _$ContentCategory {
  const factory ContentCategory({
    required String id,
    required String name,
    String? description,
    String? imageUrl,
    @Default(0) int contentCount, // Number of items in this category
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ContentCategory;

  factory ContentCategory.fromJson(Map<String, dynamic> json) => _$ContentCategoryFromJson(json);
}
