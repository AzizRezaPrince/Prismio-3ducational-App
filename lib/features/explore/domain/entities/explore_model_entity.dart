import 'package:equatable/equatable.dart';

/// Explore model entity with Sketchfab integration
/// Represents a 3D model that can be viewed using Sketchfab embed
class ExploreModelEntity extends Equatable {
  final String id;
  final String name;
  final String description;
  final String subjectId;
  final String subjectName;

  // Sketchfab integration
  final String sketchfabUid; // Sketchfab model UID
  final String? thumbnailUrl;
  final String? authorName;

  // Related content
  final List<String> lessonIds;
  final List<String> tags;

  // Metadata
  final int viewCount;
  final double rating;
  final int ratingCount;
  final bool isFeatured;
  final bool isDownloadable;

  // Timestamps
  final DateTime createdAt;
  final DateTime updatedAt;

  const ExploreModelEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.subjectId,
    required this.subjectName,
    required this.sketchfabUid,
    this.thumbnailUrl,
    this.authorName,
    this.lessonIds = const [],
    this.tags = const [],
    this.viewCount = 0,
    this.rating = 0.0,
    this.ratingCount = 0,
    this.isFeatured = false,
    this.isDownloadable = false,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Get Sketchfab embed URL for WebView
  String get sketchfabEmbedUrl =>
      'https://sketchfab.com/models/$sketchfabUid/embed'
      '?autostart=1'
      '&ui_theme=dark'
      '&ui_infos=0'
      '&ui_controls=1'
      '&ui_stop=0';

  /// Get Sketchfab model page URL
  String get sketchfabPageUrl => 'https://sketchfab.com/models/$sketchfabUid';

  /// Get Sketchfab thumbnail URL (if not custom)
  String get effectiveThumbnailUrl =>
      thumbnailUrl ??
      'https://media.sketchfab.com/models/$sketchfabUid/thumbnails/'
          '${sketchfabUid}_100x100.jpeg';

  /// Check if model has linked lessons
  bool get hasLessons => lessonIds.isNotEmpty;

  /// Get lesson count
  int get lessonCount => lessonIds.length;

  /// Create from Firestore document
  factory ExploreModelEntity.fromFirestore(
    Map<String, dynamic> data,
    String docId,
  ) {
    return ExploreModelEntity(
      id: docId,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      subjectId: data['subjectId'] ?? '',
      subjectName: data['subjectName'] ?? '',
      sketchfabUid: data['sketchfabUid'] ?? '',
      thumbnailUrl: data['thumbnailUrl'],
      authorName: data['authorName'],
      lessonIds: List<String>.from(data['lessonIds'] ?? []),
      tags: List<String>.from(data['tags'] ?? []),
      viewCount: data['viewCount'] ?? 0,
      rating: (data['rating'] ?? 0.0).toDouble(),
      ratingCount: data['ratingCount'] ?? 0,
      isFeatured: data['isFeatured'] ?? false,
      isDownloadable: data['isDownloadable'] ?? false,
      createdAt: data['createdAt']?.toDate() ?? DateTime.now(),
      updatedAt: data['updatedAt']?.toDate() ?? DateTime.now(),
    );
  }

  /// Convert to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'description': description,
      'subjectId': subjectId,
      'subjectName': subjectName,
      'sketchfabUid': sketchfabUid,
      'thumbnailUrl': thumbnailUrl,
      'authorName': authorName,
      'lessonIds': lessonIds,
      'tags': tags,
      'viewCount': viewCount,
      'rating': rating,
      'ratingCount': ratingCount,
      'isFeatured': isFeatured,
      'isDownloadable': isDownloadable,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  ExploreModelEntity copyWith({
    String? id,
    String? name,
    String? description,
    String? subjectId,
    String? subjectName,
    String? sketchfabUid,
    String? thumbnailUrl,
    String? authorName,
    List<String>? lessonIds,
    List<String>? tags,
    int? viewCount,
    double? rating,
    int? ratingCount,
    bool? isFeatured,
    bool? isDownloadable,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ExploreModelEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      subjectId: subjectId ?? this.subjectId,
      subjectName: subjectName ?? this.subjectName,
      sketchfabUid: sketchfabUid ?? this.sketchfabUid,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      authorName: authorName ?? this.authorName,
      lessonIds: lessonIds ?? this.lessonIds,
      tags: tags ?? this.tags,
      viewCount: viewCount ?? this.viewCount,
      rating: rating ?? this.rating,
      ratingCount: ratingCount ?? this.ratingCount,
      isFeatured: isFeatured ?? this.isFeatured,
      isDownloadable: isDownloadable ?? this.isDownloadable,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    subjectId,
    subjectName,
    sketchfabUid,
    thumbnailUrl,
    authorName,
    lessonIds,
    tags,
    viewCount,
    rating,
    ratingCount,
    isFeatured,
    isDownloadable,
    createdAt,
    updatedAt,
  ];
}
