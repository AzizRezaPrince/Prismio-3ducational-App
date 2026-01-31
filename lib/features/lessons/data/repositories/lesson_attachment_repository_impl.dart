import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/attachment_entity.dart';
import '../../domain/repositories/lesson_attachment_repository.dart';
import '../datasources/lesson_attachment_firebase_data_source.dart';

class LessonAttachmentRepositoryImpl implements LessonAttachmentRepository {
  final LessonAttachmentDataSource _dataSource;

  LessonAttachmentRepositoryImpl({
    required LessonAttachmentDataSource dataSource,
  }) : _dataSource = dataSource;

  @override
  Future<Either<Failure, FileAttachmentEntity>> importDocumentFile({
    required String filePath,
    required String lessonId,
    String? description,
  }) async {
    try {
      final result = await _dataSource.importDocumentFile(
        filePath: filePath,
        lessonId: lessonId,
        description: description,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, VideoAttachmentEntity>> attachVideoFile({
    required String filePath,
    required String lessonId,
    String? thumbnailPath,
    String? description,
  }) async {
    try {
      final result = await _dataSource.attachVideoFile(
        filePath: filePath,
        lessonId: lessonId,
        thumbnailPath: thumbnailPath,
        description: description,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<FileAttachmentEntity>>> getLessonFileAttachments(
    String lessonId,
  ) async {
    try {
      final result = await _dataSource.getLessonFileAttachments(lessonId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<VideoAttachmentEntity>>> getLessonVideos(
    String lessonId,
  ) async {
    try {
      final result = await _dataSource.getLessonVideos(lessonId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteFileAttachment({
    required String lessonId,
    required String attachmentId,
  }) async {
    try {
      await _dataSource.deleteFileAttachment(
        lessonId: lessonId,
        attachmentId: attachmentId,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteVideoAttachment({
    required String lessonId,
    required String videoId,
  }) async {
    try {
      await _dataSource.deleteVideoAttachment(
        lessonId: lessonId,
        videoId: videoId,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<FileAttachmentEntity>>> uploadMultipleFiles({
    required String lessonId,
    required List<String> filePaths,
  }) async {
    try {
      final results = <FileAttachmentEntity>[];
      for (final filePath in filePaths) {
        final result = await _dataSource.importDocumentFile(
          filePath: filePath,
          lessonId: lessonId,
        );
        results.add(result);
      }
      return Right(results);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Stream<double> getUploadProgress() => _dataSource.getUploadProgress();

  @override
  List<String> get supportedDocumentFormats => [
    'pdf',
    'pptx',
    'ppt',
    'docx',
    'doc',
    'xlsx',
    'xls',
    'txt',
  ];

  @override
  List<String> get supportedVideoFormats => [
    'mp4',
    'avi',
    'mkv',
    'mov',
    'webm',
    'flv',
    'wmv',
  ];

  @override
  bool isValidDocumentFormat(String fileExtension) =>
      supportedDocumentFormats.contains(fileExtension.toLowerCase());

  @override
  bool isValidVideoFormat(String fileExtension) =>
      supportedVideoFormats.contains(fileExtension.toLowerCase());
}
