// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grade_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GradeImpl _$$GradeImplFromJson(Map<String, dynamic> json) => _$GradeImpl(
      id: json['id'] as String,
      studentId: json['studentId'] as String,
      classId: json['classId'] as String,
      assessmentId: json['assessmentId'] as String,
      assessmentType:
          $enumDecode(_$AssessmentTypeEnumMap, json['assessmentType']),
      score: (json['score'] as num).toDouble(),
      maxScore: (json['maxScore'] as num?)?.toDouble(),
      feedback: json['feedback'] as String?,
      gradedAt: json['gradedAt'] == null
          ? null
          : DateTime.parse(json['gradedAt'] as String),
      graderId: json['graderId'] as String?,
    );

Map<String, dynamic> _$$GradeImplToJson(_$GradeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'studentId': instance.studentId,
      'classId': instance.classId,
      'assessmentId': instance.assessmentId,
      'assessmentType': _$AssessmentTypeEnumMap[instance.assessmentType]!,
      'score': instance.score,
      'maxScore': instance.maxScore,
      'feedback': instance.feedback,
      'gradedAt': instance.gradedAt?.toIso8601String(),
      'graderId': instance.graderId,
    };

const _$AssessmentTypeEnumMap = {
  AssessmentType.quiz: 'quiz',
  AssessmentType.lessonAssignment: 'lesson_assignment',
  AssessmentType.project: 'project',
  AssessmentType.exam: 'exam',
};
