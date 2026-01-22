import 'package:freezed_annotation/freezed_annotation.dart';

import '../constants.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

/// Represents a user in the application.
@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String email,
    required String username,
    @Default(AppConstants.studentRole) String role, // 'student', 'educator', 'admin'
    String? name,
    String? profileImageUrl,
    String? bio,
    String? website,
    @Default([]) List<String> enrolledClassIds,
    @Default([]) List<String> completedLessonIds,
    @Default([]) List<String> completedQuizIds,
    @Default(0) int totalPoints,
    @Default([]) List<String> achievements,
    @Default(false) bool isPremium,
    DateTime? createdAt,
    DateTime? updatedAt,
    // Add other user-specific fields as needed
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

  const UserModel._(); // Private constructor for custom methods

  /// Helper to check if the user is an admin.
  bool get isAdmin => role == AppConstants.adminRole;

  /// Helper to check if the user is an educator.
  bool get isEducator => role == AppConstants.educatorRole;

  /// Helper to check if the user is a student.
  bool get isStudent => role == AppConstants.studentRole;
}
