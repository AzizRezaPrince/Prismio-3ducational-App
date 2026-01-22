import 'package:freezed_annotation/freezed_annotation.dart';

part 'enrollment_model.freezed.dart';
part 'enrollment_model.g.dart';

/// Represents a student's enrollment in a class.
@freezed
class Enrollment with _$Enrollment {
  const factory Enrollment({
    required String id, // Unique ID for the enrollment
    required String classId,
    required String studentId,
    required String educatorId, // Denormalized for easier query
    required DateTime enrollmentDate,
    @Default(false) bool isActive,
    DateTime? dropDate,
  }) = _Enrollment;

  factory Enrollment.fromJson(Map<String, dynamic> json) => _$EnrollmentFromJson(json);
}
