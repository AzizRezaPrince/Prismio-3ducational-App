// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_review_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppReviewImpl _$$AppReviewImplFromJson(Map<String, dynamic> json) =>
    _$AppReviewImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewText: json['reviewText'] as String?,
      submittedAt: json['submittedAt'] == null
          ? null
          : DateTime.parse(json['submittedAt'] as String),
      appVersion: json['appVersion'] as String?,
      deviceModel: json['deviceModel'] as String?,
      isPublic: json['isPublic'] as bool? ?? false,
      adminResponse: json['adminResponse'] as String?,
      adminResponseAt: json['adminResponseAt'] == null
          ? null
          : DateTime.parse(json['adminResponseAt'] as String),
    );

Map<String, dynamic> _$$AppReviewImplToJson(_$AppReviewImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'rating': instance.rating,
      'reviewText': instance.reviewText,
      'submittedAt': instance.submittedAt?.toIso8601String(),
      'appVersion': instance.appVersion,
      'deviceModel': instance.deviceModel,
      'isPublic': instance.isPublic,
      'adminResponse': instance.adminResponse,
      'adminResponseAt': instance.adminResponseAt?.toIso8601String(),
    };
