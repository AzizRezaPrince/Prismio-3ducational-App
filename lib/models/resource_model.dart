import 'package:freezed_annotation/freezed_annotation.dart';

part 'resource_model.freezed.dart';
part 'resource_model.g.dart';

/// Represents an external resource or downloadable file.
@freezed
class Resource with _$Resource {
  const factory Resource({
    required String id,
    required String title,
    required String description,
    required String fileUrl, // URL to the downloadable file (PDF, document, etc.)
    required ResourceType type,
    String? thumbnailUrl,
    @Default([]) List<String> categories,
    @Default([]) List<String> tags,
    @Default(false) bool isPremium,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Resource;

  factory Resource.fromJson(Map<String, dynamic> json) => _$ResourceFromJson(json);
}

/// Defines the types of resources.
enum ResourceType {
  @JsonValue('pdf')
  pdf,
  @JsonValue('document')
  document, // e.g., Word, Google Doc
  @JsonValue('spreadsheet')
  spreadsheet, // e.g., Excel, Google Sheet
  @JsonValue('presentation')
  presentation, // e.g., PowerPoint, Google Slides
  @JsonValue('audio')
  audio,
  @JsonValue('image')
  image,
  @JsonValue('external_link')
  externalLink,
  @JsonValue('other')
  other,
}
