// New events to add to lessons_event.dart (append at the end)

/// Import document file (PDF, PPTX, DOCX, etc.)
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

/// Attach video file to lesson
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

/// Load lesson file attachments
class LessonFileAttachmentsLoadRequested extends LessonsEvent {
  final String lessonId;

  const LessonFileAttachmentsLoadRequested({required this.lessonId});

  @override
  List<Object?> get props => [lessonId];
}

/// Load lesson video attachments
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

/// Upload multiple document files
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
