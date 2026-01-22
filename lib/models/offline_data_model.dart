import 'package:freezed_annotation/freezed_annotation.dart';

part 'offline_data_model.freezed.dart';
part 'offline_data_model.g.dart';

/// Represents a piece of content downloaded for offline use.
@freezed
class OfflineDataEntry with _$OfflineDataEntry {
  const factory OfflineDataEntry({
    required String contentId,
    required OfflineContentType contentType,
    required String title,
    required DateTime downloadedAt,
    @Default([]) List<OfflineFileRef> localFileRefs, // List of files associated with this content
    @Default(0) int sizeBytes,
  }) = _OfflineDataEntry;

  factory OfflineDataEntry.fromJson(Map<String, dynamic> json) => _$OfflineDataEntryFromJson(json);
}

/// Represents a reference to a locally stored file.
@freezed
class OfflineFileRef with _$OfflineFileRef {
  const factory OfflineFileRef({
    required String originalUrl, // Original URL of the file
    required String localPath, // Path relative to the app's offline directory
    required String fileName,
    @Default(0) int sizeBytes,
  }) = _OfflineFileRef;

  factory OfflineFileRef.fromJson(Map<String, dynamic> json) => _$OfflineFileRefFromJson(json);
}

/// Defines the types of content that can be downloaded for offline use.
enum OfflineContentType {
  @JsonValue('lesson')
  lesson,
  @JsonValue('quiz')
  quiz,
  @JsonValue('three_d_model')
  threeDModel,
  @JsonValue('resource')
  resource,
}
