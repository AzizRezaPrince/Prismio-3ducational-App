import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/lesson_entity.dart';

/// Repository for lesson upload operations
abstract class LessonUploadRepository {
  /// Upload a new lesson with associated models
  Future<Either<Failure, LessonEntity>> uploadLesson({
    required String title,
    required String description,
    required String content,
    required String category,
    required List<String> tags,
    required String difficulty,
    required int durationMinutes,
    required List<String> modelIds,
    String? thumbnailPath,
    bool isPremium = false,
  });

  /// Upload lesson thumbnail
  Future<Either<Failure, String>> uploadThumbnail(String filePath);

  /// Update existing lesson
  Future<Either<Failure, LessonEntity>> updateLesson({
    required String lessonId,
    required String title,
    required String description,
    required String content,
    required String category,
    required List<String> tags,
    required String difficulty,
    required int durationMinutes,
    required List<String> modelIds,
    String? thumbnailPath,
    bool isPremium = false,
  });

  /// Delete lesson
  Future<Either<Failure, void>> deleteLesson(String lessonId);

  /// Upload model file for lesson
  Future<Either<Failure, String>> uploadModelFile({
    required String modelPath,
    required String modelName,
    required String category,
  });

  /// Get upload progress stream
  Stream<double> getUploadProgress();
}
