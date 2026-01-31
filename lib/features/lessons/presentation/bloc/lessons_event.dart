import 'package:equatable/equatable.dart';

/// Lessons events
abstract class LessonsEvent extends Equatable {
  const LessonsEvent();

  @override
  List<Object?> get props => [];
}

/// Load lessons
class LessonsLoadRequested extends LessonsEvent {
  final String? category;
  final String? difficulty;
  final bool? isPremium;
  final bool refresh;

  const LessonsLoadRequested({
    this.category,
    this.difficulty,
    this.isPremium,
    this.refresh = false,
  });

  @override
  List<Object?> get props => [category, difficulty, isPremium, refresh];
}

/// Load featured lessons
class LessonsFeaturedLoadRequested extends LessonsEvent {
  const LessonsFeaturedLoadRequested();
}

/// Load lesson details
class LessonDetailsLoadRequested extends LessonsEvent {
  final String lessonId;

  const LessonDetailsLoadRequested({required this.lessonId});

  @override
  List<Object?> get props => [lessonId];
}

/// Search lessons
class LessonsSearchRequested extends LessonsEvent {
  final String query;

  const LessonsSearchRequested({required this.query});

  @override
  List<Object?> get props => [query];
}

/// Toggle bookmark
class LessonBookmarkToggled extends LessonsEvent {
  final String lessonId;
  final bool isBookmarked;

  const LessonBookmarkToggled({
    required this.lessonId,
    required this.isBookmarked,
  });

  @override
  List<Object?> get props => [lessonId, isBookmarked];
}

/// Download lesson
class LessonDownloadRequested extends LessonsEvent {
  final String lessonId;

  const LessonDownloadRequested({required this.lessonId});

  @override
  List<Object?> get props => [lessonId];
}

/// Remove downloaded lesson
class LessonDownloadRemoved extends LessonsEvent {
  final String lessonId;

  const LessonDownloadRemoved({required this.lessonId});

  @override
  List<Object?> get props => [lessonId];
}

/// Load downloaded lessons
class LessonsDownloadedLoadRequested extends LessonsEvent {
  const LessonsDownloadedLoadRequested();
}

/// Load bookmarked lessons
class LessonsBookmarkedLoadRequested extends LessonsEvent {
  final String userId;

  const LessonsBookmarkedLoadRequested({required this.userId});

  @override
  List<Object?> get props => [userId];
}

/// Mark lesson as viewed
class LessonViewedMarked extends LessonsEvent {
  final String lessonId;

  const LessonViewedMarked({required this.lessonId});

  @override
  List<Object?> get props => [lessonId];
}

/// Mark lesson as completed
class LessonCompletedMarked extends LessonsEvent {
  final String lessonId;

  const LessonCompletedMarked({required this.lessonId});

  @override
  List<Object?> get props => [lessonId];
}

/// Load categories
class LessonsCategoriesLoadRequested extends LessonsEvent {
  const LessonsCategoriesLoadRequested();
}

/// Load more lessons (pagination)
class LessonsLoadMoreRequested extends LessonsEvent {
  const LessonsLoadMoreRequested();
}
/// Upload lesson
class LessonUploadRequested extends LessonsEvent {
  final String title;
  final String description;
  final String content;
  final String category;
  final List<String> tags;
  final String difficulty;
  final int durationMinutes;
  final List<String> modelIds;
  final String? thumbnailPath;
  final bool isPremium;

  const LessonUploadRequested({
    required this.title,
    required this.description,
    required this.content,
    required this.category,
    this.tags = const [],
    this.difficulty = 'intermediate',
    this.durationMinutes = 10,
    this.modelIds = const [],
    this.thumbnailPath,
    this.isPremium = false,
  });

  @override
  List<Object?> get props => [
    title,
    description,
    content,
    category,
    tags,
    difficulty,
    durationMinutes,
    modelIds,
    thumbnailPath,
    isPremium,
  ];
}

/// Upload model file
class ModelUploadRequested extends LessonsEvent {
  final String modelPath;
  final String modelName;
  final String category;
  final String lessonId;

  const ModelUploadRequested({
    required this.modelPath,
    required this.modelName,
    required this.category,
    required this.lessonId,
  });

  @override
  List<Object?> get props => [modelPath, modelName, category, lessonId];
}

/// Import document file
class DocumentFileImported extends LessonsEvent {
  final String filePath;
  final String lessonId;
  final String? description;

  const DocumentFileImported({
    required this.filePath,
    required this.lessonId,
    this.description,
  });

  @override
  List<Object?> get props => [filePath, lessonId, description];
}

/// Attach video file
class VideoFileAttached extends LessonsEvent {
  final String videoPath;
  final String lessonId;
  final String? thumbnailPath;
  final String? description;

  const VideoFileAttached({
    required this.videoPath,
    required this.lessonId,
    this.thumbnailPath,
    this.description,
  });

  @override
  List<Object?> get props => [videoPath, lessonId, thumbnailPath, description];
}

/// Load file attachments
class LessonFileAttachmentsLoadRequested extends LessonsEvent {
  final String lessonId;

  const LessonFileAttachmentsLoadRequested({required this.lessonId});

  @override
  List<Object?> get props => [lessonId];
}

/// Load video attachments
class LessonVideoAttachmentsLoadRequested extends LessonsEvent {
  final String lessonId;

  const LessonVideoAttachmentsLoadRequested({required this.lessonId});

  @override
  List<Object?> get props => [lessonId];
}

/// Delete file attachment
class FileAttachmentDeleted extends LessonsEvent {
  final String lessonId;
  final String attachmentId;

  const FileAttachmentDeleted({
    required this.lessonId,
    required this.attachmentId,
  });

  @override
  List<Object?> get props => [lessonId, attachmentId];
}

/// Delete video attachment
class VideoAttachmentDeleted extends LessonsEvent {
  final String lessonId;
  final String videoId;

  const VideoAttachmentDeleted({
    required this.lessonId,
    required this.videoId,
  });

  @override
  List<Object?> get props => [lessonId, videoId];
}

/// Import multiple documents
class MultipleDocumentsImported extends LessonsEvent {
  final List<String> filePaths;
  final String lessonId;

  const MultipleDocumentsImported({
    required this.filePaths,
    required this.lessonId,
  });

  @override
  List<Object?> get props => [filePaths, lessonId];
}

/// Embed video from URL
class VideoUrlEmbedded extends LessonsEvent {
  final String videoUrl;
  final String videoTitle;
  final String lessonId;

  const VideoUrlEmbedded({
    required this.videoUrl,
    required this.videoTitle,
    required this.lessonId,
  });

  @override
  List<Object?> get props => [videoUrl, videoTitle, lessonId];
}