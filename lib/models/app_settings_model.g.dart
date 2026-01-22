// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppSettingsImpl _$$AppSettingsImplFromJson(Map<String, dynamic> json) =>
    _$AppSettingsImpl(
      id: json['id'] as String? ?? 'global_settings',
      maintenanceMode: json['maintenanceMode'] as bool? ?? false,
      maintenanceMessage: json['maintenanceMessage'] as String?,
      allowNewRegistrations: json['allowNewRegistrations'] as bool? ?? false,
      featuredContentIds: (json['featuredContentIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      enableGeminiAI: json['enableGeminiAI'] as bool? ?? false,
      enableRevenueCat: json['enableRevenueCat'] as bool? ?? false,
      enableDiscussionForums: json['enableDiscussionForums'] as bool? ?? false,
      enableLeaderboard: json['enableLeaderboard'] as bool? ?? false,
      lastUpdatedAt: json['lastUpdatedAt'] == null
          ? null
          : DateTime.parse(json['lastUpdatedAt'] as String),
    );

Map<String, dynamic> _$$AppSettingsImplToJson(_$AppSettingsImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'maintenanceMode': instance.maintenanceMode,
      'maintenanceMessage': instance.maintenanceMessage,
      'allowNewRegistrations': instance.allowNewRegistrations,
      'featuredContentIds': instance.featuredContentIds,
      'enableGeminiAI': instance.enableGeminiAI,
      'enableRevenueCat': instance.enableRevenueCat,
      'enableDiscussionForums': instance.enableDiscussionForums,
      'enableLeaderboard': instance.enableLeaderboard,
      'lastUpdatedAt': instance.lastUpdatedAt?.toIso8601String(),
    };
