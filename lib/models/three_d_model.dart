import 'package:freezed_annotation/freezed_annotation.dart';

part 'three_d_model.freezed.dart';
part 'three_d_model.g.dart';

/// Represents a 3D model available in the application.
@freezed
class ThreeDModel with _$ThreeDModel {
  const factory ThreeDModel({
    required String id,
    required String title,
    required String description,
    required String fileUrl, // URL to .glb or .gltf file
    String? thumbnailUrl, // URL to an image thumbnail
    @Default([]) List<String> tags,
    @Default([]) List<String> categories,
    @Default(0) int viewCount,
    @Default(0) double rating,
    @Default(false) bool isPremium,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ThreeDModel;

  factory ThreeDModel.fromJson(Map<String, dynamic> json) => _$ThreeDModelFromJson(json);
}
