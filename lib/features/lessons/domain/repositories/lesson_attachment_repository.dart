import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/attachment_entity.dart';

/// Repository for file and video attachment operations
abstract class LessonAttachmentRepository {
  /// Import document files (PDF, PPTX, DOCX, etc.)
  Future<Either<Failure, FileAttachmentEntity>> importDocumentFile({
    required String filePath,
    required String lessonId,
    String? description,
  });

  /// Attach video file to lesson
  Future<Either<Failure, VideoAttachmentEntity>> attachVideoFile({
    required String filePath,
    required String lessonId,
    String? thumbnailPath,
    String? description,
  });

  /// Get all attachments for a lesson
  Future<Either<Failure, List<FileAttachmentEntity>>> getLessonFileAttachments(
    String lessonId,
  );

  /// Get all videos for a lesson
  Future<Either<Failure, List<VideoAttachmentEntity>>> getLessonVideos(
    String lessonId,
  );

  /// Delete file attachment
  Future<Either<Failure, void>> deleteFileAttachment({
    required String lessonId,
    required String attachmentId,
  });

  /// Delete video attachment
  Future<Either<Failure, void>> deleteVideoAttachment({
    required String lessonId,
    required String videoId,
  });

  /// Update attachment description
  Future<Either<Failure, FileAttachmentEntity>> updateFileDescription({
    required String lessonId,
    required String attachmentId,
    required String description,
  });

  /// Update video description
  Future<Either<Failure, VideoAttachmentEntity>> updateVideoDescription({
    required String lessonId,
    required String videoId,
    required String description,
  });

  /// Upload files in batch
  Future<Either<Failure, List<FileAttachmentEntity>>> uploadMultipleFiles({
    required String lessonId,
    required List<String> filePaths,
  });

  /// Stream upload progress
  Stream<double> getUploadProgress();

  /// Get supported file formats
  List<String> get supportedDocumentFormats =>
      ['pdf', 'pptx', 'ppt', 'docx', 'doc', 'xlsx', 'xls', 'txt'];

  /// Get supported video formats
  List<String> get supportedVideoFormats =>
      ['mp4', 'avi', 'mkv', 'mov', 'webm', 'flv', 'wmv'];

  /// Validate file format
  bool isValidDocumentFormat(String fileName) {
    final extension = fileName.split('.').last.toLowerCase();
    return supportedDocumentFormats.contains(extension);
  }

  /// Validate video format
  bool isValidVideoFormat(String fileName) {
    final extension = fileName.split('.').last.toLowerCase();
    return supportedVideoFormats.contains(extension);
  }
}
