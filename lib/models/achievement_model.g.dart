// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievement_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AchievementImpl _$$AchievementImplFromJson(Map<String, dynamic> json) =>
    _$AchievementImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      iconUrl: json['iconUrl'] as String,
      type: $enumDecode(_$AchievementTypeEnumMap, json['type']),
      threshold: (json['threshold'] as num?)?.toInt() ?? 0,
      pointsAwarded: (json['pointsAwarded'] as num?)?.toInt() ?? 0,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$AchievementImplToJson(_$AchievementImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'iconUrl': instance.iconUrl,
      'type': _$AchievementTypeEnumMap[instance.type]!,
      'threshold': instance.threshold,
      'pointsAwarded': instance.pointsAwarded,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$AchievementTypeEnumMap = {
  AchievementType.lessonCompletion: 'lesson_completion',
  AchievementType.quizMastery: 'quiz_mastery',
  AchievementType.totalPoints: 'total_points',
  AchievementType.streak: 'streak',
  AchievementType.firstLogin: 'first_login',
  AchievementType.custom: 'custom',
};
