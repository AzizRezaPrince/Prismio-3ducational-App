import 'package:freezed_annotation/freezed_annotation.dart';

part 'class_model.freezed.dart';
part 'class_model.g.dart';

/// Represents a class created by an educator.
@freezed
class ClassModel with _$ClassModel {
  const factory ClassModel({
    required String id,
    required String name,
    required String description,
    required String educatorId, // User ID of the educator
    @Default([]) List<String> studentIds, // List of User IDs enrolled in the class
    @Default([]) List<String> assignedLessonIds,
    @Default([]) List<String> assignedQuizIds,
    @Default([]) List<String> learningPathIds,
    String? classImageUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ClassModel;

  factory ClassModel.fromJson(Map<String, dynamic> json) => _$ClassModelFromJson(json);
}
