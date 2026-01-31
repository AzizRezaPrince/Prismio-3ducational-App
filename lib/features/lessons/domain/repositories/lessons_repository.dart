import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/lesson_entity.dart';

/// Lessons repository interface
abstract class LessonsRepository {
  /// Get all lessons with optional filters
  Future<Either<Failure, List<LessonEntity>>> getLessons({
    String? category,
    String? difficulty,
    String? searchQuery,
    bool? isPremium,
    int limit = 20,
    String? lastDocumentId,
  });

  /// Get lesson by ID
  Future<Either<Failure, LessonEntity>> getLessonById(String id);

  /// Get lessons by category
  Future<Either<Failure, List<LessonEntity>>> getLessonsByCategory(
    String category, {
    int limit = 20,
  });

  /// Get featured/recommended lessons
  Future<Either<Failure, List<LessonEntity>>> getFeaturedLessons({
    int limit = 10,
  });

  /// Get user's bookmarked lessons
  Future<Either<Failure, List<LessonEntity>>> getBookmarkedLessons(
    String userId,
  );

  /// Get user's downloaded lessons (offline)
  Future<Either<Failure, List<LessonEntity>>> getDownloadedLessons();

  /// Search lessons
  Future<Either<Failure, List<LessonEntity>>> searchLessons(
    String query, {
    int limit = 20,
  });

  /// Create a new lesson (teacher/admin only)
  Future<Either<Failure, LessonEntity>> createLesson(LessonEntity lesson);

  /// Update lesson (teacher/admin only)
  Future<Either<Failure, LessonEntity>> updateLesson(LessonEntity lesson);

  /// Delete lesson (admin only)
  Future<Either<Failure, void>> deleteLesson(String id);

  /// Bookmark/unbookmark lesson
  Future<Either<Failure, void>> toggleBookmark({
    required String userId,
    required String lessonId,
    required bool isBookmarked,
  });

  /// Download lesson for offline access
  Future<Either<Failure, void>> downloadLesson(String lessonId);

  /// Remove downloaded lesson
  Future<Either<Failure, void>> removeDownloadedLesson(String lessonId);

  /// Mark lesson as viewed
  Future<Either<Failure, void>> markLessonViewed({
    required String userId,
    required String lessonId,
  });

  /// Mark lesson as completed
  Future<Either<Failure, void>> markLessonCompleted({
    required String userId,
    required String lessonId,
  });

  /// Rate a lesson
  Future<Either<Failure, void>> rateLesson({
    required String lessonId,
    required double rating,
  });

  /// Get categories with lesson counts
  Future<Either<Failure, Map<String, int>>> getCategoriesWithCount();
}
