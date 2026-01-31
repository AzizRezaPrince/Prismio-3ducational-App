import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/subject_entity.dart';
import '../entities/explore_model_entity.dart';
import '../../../lessons/domain/entities/lesson_entity.dart';

/// Search result containing subjects, models, and lessons
class ExploreSearchResult {
  final List<SubjectEntity> subjects;
  final List<ExploreModelEntity> models;
  final List<LessonEntity> lessons;

  const ExploreSearchResult({
    this.subjects = const [],
    this.models = const [],
    this.lessons = const [],
  });

  bool get isEmpty => subjects.isEmpty && models.isEmpty && lessons.isEmpty;
  int get totalCount => subjects.length + models.length + lessons.length;
}

/// Repository interface for Explore feature
abstract class ExploreRepository {
  /// Get all active subjects
  Future<Either<Failure, List<SubjectEntity>>> getSubjects();

  /// Get subject by ID
  Future<Either<Failure, SubjectEntity>> getSubjectById(String subjectId);

  /// Get models by subject ID
  Future<Either<Failure, List<ExploreModelEntity>>> getModelsBySubject(
    String subjectId, {
    int? limit,
    String? lastDocId,
  });

  /// Get all models (optionally filtered)
  Future<Either<Failure, List<ExploreModelEntity>>> getAllModels({
    int? limit,
    String? lastDocId,
    bool featuredOnly = false,
  });

  /// Get model by ID
  Future<Either<Failure, ExploreModelEntity>> getModelById(String modelId);

  /// Get featured models
  Future<Either<Failure, List<ExploreModelEntity>>> getFeaturedModels({
    int limit = 10,
  });

  /// Get lessons by IDs (for model details)
  Future<Either<Failure, List<LessonEntity>>> getLessonsByIds(
    List<String> lessonIds,
  );

  /// Search across subjects, models, and lessons
  Future<Either<Failure, ExploreSearchResult>> search(
    String query, {
    int limit = 20,
  });

  /// Increment model view count
  Future<Either<Failure, void>> incrementModelViewCount(String modelId);
}
