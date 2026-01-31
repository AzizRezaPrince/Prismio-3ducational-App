import 'package:equatable/equatable.dart';
import '../../domain/entities/lesson_entity.dart';

/// Lessons states
abstract class LessonsState extends Equatable {
  const LessonsState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class LessonsInitial extends LessonsState {
  const LessonsInitial();
}

/// Loading state
class LessonsLoading extends LessonsState {
  const LessonsLoading();
}

/// Lessons loaded successfully
class LessonsLoaded extends LessonsState {
  final List<LessonEntity> lessons;
  final bool hasMore;
  final String? lastDocumentId;

  const LessonsLoaded({
    required this.lessons,
    this.hasMore = false,
    this.lastDocumentId,
  });

  @override
  List<Object?> get props => [lessons, hasMore, lastDocumentId];

  LessonsLoaded copyWith({
    List<LessonEntity>? lessons,
    bool? hasMore,
    String? lastDocumentId,
  }) {
    return LessonsLoaded(
      lessons: lessons ?? this.lessons,
      hasMore: hasMore ?? this.hasMore,
      lastDocumentId: lastDocumentId ?? this.lastDocumentId,
    );
  }
}

/// Featured lessons loaded
class LessonsFeaturedLoaded extends LessonsState {
  final List<LessonEntity> lessons;

  const LessonsFeaturedLoaded({required this.lessons});

  @override
  List<Object?> get props => [lessons];
}

/// Lesson details loaded
class LessonDetailsLoaded extends LessonsState {
  final LessonEntity lesson;

  const LessonDetailsLoaded({required this.lesson});

  @override
  List<Object?> get props => [lesson];
}

/// Search results
class LessonsSearchResults extends LessonsState {
  final List<LessonEntity> lessons;
  final String query;

  const LessonsSearchResults({required this.lessons, required this.query});

  @override
  List<Object?> get props => [lessons, query];
}

/// Categories loaded
class LessonsCategoriesLoaded extends LessonsState {
  final Map<String, int> categories;

  const LessonsCategoriesLoaded({required this.categories});

  @override
  List<Object?> get props => [categories];
}

/// Downloaded lessons loaded
class LessonsDownloadedLoaded extends LessonsState {
  final List<LessonEntity> lessons;

  const LessonsDownloadedLoaded({required this.lessons});

  @override
  List<Object?> get props => [lessons];
}

/// Bookmarked lessons loaded
class LessonsBookmarkedLoaded extends LessonsState {
  final List<LessonEntity> lessons;

  const LessonsBookmarkedLoaded({required this.lessons});

  @override
  List<Object?> get props => [lessons];
}

/// Lesson download in progress
class LessonDownloading extends LessonsState {
  final String lessonId;
  final double progress;

  const LessonDownloading({required this.lessonId, this.progress = 0});

  @override
  List<Object?> get props => [lessonId, progress];
}

/// Lesson downloaded successfully
class LessonDownloaded extends LessonsState {
  final String lessonId;

  const LessonDownloaded({required this.lessonId});

  @override
  List<Object?> get props => [lessonId];
}

/// Bookmark toggled
class LessonBookmarkToggleSuccess extends LessonsState {
  final String lessonId;
  final bool isBookmarked;

  const LessonBookmarkToggleSuccess({
    required this.lessonId,
    required this.isBookmarked,
  });

  @override
  List<Object?> get props => [lessonId, isBookmarked];
}

/// Lesson upload loading
class LessonUploadLoading extends LessonsState {
  final double progress;

  const LessonUploadLoading({this.progress = 0.0});

  @override
  List<Object?> get props => [progress];
}

/// Lesson uploaded successfully
class LessonUploadSuccess extends LessonsState {
  final LessonEntity lesson;

  const LessonUploadSuccess({required this.lesson});

  @override
  List<Object?> get props => [lesson];
}

/// Model upload loading
class ModelUploadLoading extends LessonsState {
  final double progress;

  const ModelUploadLoading({this.progress = 0.0});

  @override
  List<Object?> get props => [progress];
}

/// Model uploaded successfully
class ModelUploadSuccess extends LessonsState {
  final String modelId;
  final String modelName;

  const ModelUploadSuccess({
    required this.modelId,
    required this.modelName,
  });

  @override
  List<Object?> get props => [modelId, modelName];
}

/// Error state
class LessonsError extends LessonsState {
  final String message;

  const LessonsError({required this.message});

  @override
  List<Object?> get props => [message];
}
/// Document file import loading
class DocumentFileImportLoading extends LessonsState {
  final double progress;

  const DocumentFileImportLoading({this.progress = 0.0});

  @override
  List<Object?> get props => [progress];
}

/// Document file imported successfully
class DocumentFileImportSuccess extends LessonsState {
  final String fileName;
  final String fileType;

  const DocumentFileImportSuccess({
    required this.fileName,
    required this.fileType,
  });

  @override
  List<Object?> get props => [fileName, fileType];
}

/// Video file attachment loading
class VideoFileAttachmentLoading extends LessonsState {
  final double progress;

  const VideoFileAttachmentLoading({this.progress = 0.0});

  @override
  List<Object?> get props => [progress];
}

/// Video file attached successfully
class VideoFileAttachmentSuccess extends LessonsState {
  final String videoTitle;
  final int durationSeconds;

  const VideoFileAttachmentSuccess({
    required this.videoTitle,
    required this.durationSeconds,
  });

  @override
  List<Object?> get props => [videoTitle, durationSeconds];
}

/// File attachments loaded
class FileAttachmentsLoaded extends LessonsState {
  final List<Map<String, dynamic>> attachments;

  const FileAttachmentsLoaded({required this.attachments});

  @override
  List<Object?> get props => [attachments];
}

/// Video attachments loaded
class VideoAttachmentsLoaded extends LessonsState {
  final List<Map<String, dynamic>> videos;

  const VideoAttachmentsLoaded({required this.videos});

  @override
  List<Object?> get props => [videos];
}

/// Attachment deleted successfully
class AttachmentDeletedSuccess extends LessonsState {
  final String attachmentId;

  const AttachmentDeletedSuccess({required this.attachmentId});

  @override
  List<Object?> get props => [attachmentId];
}

/// Multiple documents import loading
class MultipleDocumentsImportLoading extends LessonsState {
  final int totalFiles;
  final int uploadedFiles;
  final double progress;

  const MultipleDocumentsImportLoading({
    required this.totalFiles,
    required this.uploadedFiles,
    this.progress = 0.0,
  });

  @override
  List<Object?> get props => [totalFiles, uploadedFiles, progress];
}

/// Multiple documents imported successfully
class MultipleDocumentsImportSuccess extends LessonsState {
  final int uploadedCount;
  final List<String> fileNames;

  const MultipleDocumentsImportSuccess({
    required this.uploadedCount,
    required this.fileNames,
  });

  @override
  List<Object?> get props => [uploadedCount, fileNames];
}