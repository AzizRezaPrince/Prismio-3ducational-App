// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offline_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OfflineDataEntryImpl _$$OfflineDataEntryImplFromJson(
        Map<String, dynamic> json) =>
    _$OfflineDataEntryImpl(
      contentId: json['contentId'] as String,
      contentType:
          $enumDecode(_$OfflineContentTypeEnumMap, json['contentType']),
      title: json['title'] as String,
      downloadedAt: DateTime.parse(json['downloadedAt'] as String),
      localFileRefs: (json['localFileRefs'] as List<dynamic>?)
              ?.map((e) => OfflineFileRef.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      sizeBytes: (json['sizeBytes'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$OfflineDataEntryImplToJson(
        _$OfflineDataEntryImpl instance) =>
    <String, dynamic>{
      'contentId': instance.contentId,
      'contentType': _$OfflineContentTypeEnumMap[instance.contentType]!,
      'title': instance.title,
      'downloadedAt': instance.downloadedAt.toIso8601String(),
      'localFileRefs': instance.localFileRefs,
      'sizeBytes': instance.sizeBytes,
    };

const _$OfflineContentTypeEnumMap = {
  OfflineContentType.lesson: 'lesson',
  OfflineContentType.quiz: 'quiz',
  OfflineContentType.threeDModel: 'three_d_model',
  OfflineContentType.resource: 'resource',
};

_$OfflineFileRefImpl _$$OfflineFileRefImplFromJson(Map<String, dynamic> json) =>
    _$OfflineFileRefImpl(
      originalUrl: json['originalUrl'] as String,
      localPath: json['localPath'] as String,
      fileName: json['fileName'] as String,
      sizeBytes: (json['sizeBytes'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$OfflineFileRefImplToJson(
        _$OfflineFileRefImpl instance) =>
    <String, dynamic>{
      'originalUrl': instance.originalUrl,
      'localPath': instance.localPath,
      'fileName': instance.fileName,
      'sizeBytes': instance.sizeBytes,
    };
