import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/quiz_entity.dart';

/// Quiz repository interface
abstract class QuizRepository {
  /// Get quiz by ID
  Future<Either<Failure, QuizEntity>> getQuizById(String id);

  /// Get quizzes for a lesson
  Future<Either<Failure, List<QuizEntity>>> getQuizzesForLesson(
    String lessonId,
  );

  /// Get all approved/published quizzes (for students)
  Future<Either<Failure, List<QuizEntity>>> getApprovedQuizzes({
    int limit = 20,
    String? lastDocumentId,
  });

  /// Get all published quizzes (alias for getApprovedQuizzes)
  Future<Either<Failure, List<QuizEntity>>> getPublishedQuizzes({
    int limit = 20,
    String? lastDocumentId,
  });

  /// Get pending quizzes for approval (teacher/admin)
  Future<Either<Failure, List<QuizEntity>>> getPendingQuizzes();

  /// Get quizzes by status (teacher/admin)
  Future<Either<Failure, List<QuizEntity>>> getQuizzesByStatus(
    QuizStatus status, {
    int limit = 50,
  });

  /// Get all draft quizzes (teacher/admin)
  Future<Either<Failure, List<QuizEntity>>> getDraftQuizzes();

  /// Get all quizzes in review status (teacher/admin)
  Future<Either<Failure, List<QuizEntity>>> getReviewQuizzes({int limit = 20});

  /// Get quizzes created by a specific user (teacher/admin)
  Future<Either<Failure, List<QuizEntity>>> getQuizzesByAuthor(
    String authorId, {
    QuizStatus? status,
  });

  /// Generate quiz questions using AI (always creates as DRAFT)
  Future<Either<Failure, List<QuizQuestion>>> generateQuizQuestions({
    required String lessonId,
    required String lessonContent,
    int questionCount = 5,
    String difficulty = 'medium',
  });

  /// Create a new quiz (always starts as DRAFT)
  Future<Either<Failure, QuizEntity>> createQuiz(QuizEntity quiz);

  /// Update quiz (only if status allows editing)
  Future<Either<Failure, QuizEntity>> updateQuiz(QuizEntity quiz);

  // ============ QUIZ EDITOR METHODS (Admin/Teacher only) ============

  /// Update a single question in a quiz
  Future<Either<Failure, QuizEntity>> updateQuestion({
    required String quizId,
    required int questionIndex,
    required QuizQuestion updatedQuestion,
    required String editorId,
  });

  /// Add a new question to a quiz
  Future<Either<Failure, QuizEntity>> addQuestion({
    required String quizId,
    required QuizQuestion newQuestion,
    required String editorId,
  });

  /// Delete a question from a quiz
  Future<Either<Failure, QuizEntity>> deleteQuestion({
    required String quizId,
    required int questionIndex,
    required String editorId,
  });

  /// Reorder questions in a quiz
  Future<Either<Failure, QuizEntity>> reorderQuestions({
    required String quizId,
    required List<int> newOrder,
    required String editorId,
  });

  /// Submit quiz for review (DRAFT -> REVIEW)
  Future<Either<Failure, QuizEntity>> submitForReview({
    required String quizId,
    required String submitterId,
  });

  /// Publish quiz (REVIEW -> PUBLISHED)
  Future<Either<Failure, QuizEntity>> publishQuiz({
    required String quizId,
    required String approverId,
  });

  /// Unpublish quiz (PUBLISHED -> DRAFT)
  Future<Either<Failure, QuizEntity>> unpublishQuiz({
    required String quizId,
    required String editorId,
  });

  /// Archive quiz (any status -> ARCHIVED)
  Future<Either<Failure, QuizEntity>> archiveQuiz({
    required String quizId,
    required String editorId,
  });

  /// Approve quiz (teacher/admin) - backward compatibility
  Future<Either<Failure, void>> approveQuiz({
    required String quizId,
    required String approverId,
  });

  /// Reject quiz (teacher/admin)
  Future<Either<Failure, void>> rejectQuiz({
    required String quizId,
    required String reason,
  });

  /// Delete quiz (permanently)
  Future<Either<Failure, void>> deleteQuiz(String id);

  /// Duplicate a quiz (creates a new draft copy)
  Future<Either<Failure, QuizEntity>> duplicateQuiz({
    required String quizId,
    required String creatorId,
  });

  // ============ QUIZ ATTEMPT METHODS (Students) ============

  /// Submit quiz attempt
  Future<Either<Failure, QuizAttemptEntity>> submitQuizAttempt({
    required String quizId,
    required String lessonId,
    required String userId,
    required List<QuizAnswer> answers,
    required int timeSpent,
  });

  /// Get user's quiz attempts
  Future<Either<Failure, List<QuizAttemptEntity>>> getUserQuizAttempts(
    String userId, {
    String? lessonId,
    int limit = 20,
  });

  /// Get quiz attempt by ID
  Future<Either<Failure, QuizAttemptEntity>> getQuizAttemptById(String id);

  /// Get quiz statistics
  Future<Either<Failure, Map<String, dynamic>>> getQuizStatistics(
    String quizId,
  );

  // ============ OFFLINE SYNC METHODS ============

  /// Save quiz to local cache for offline editing
  Future<Either<Failure, void>> cacheQuizLocally(QuizEntity quiz);

  /// Get locally cached quizzes
  Future<Either<Failure, List<QuizEntity>>> getCachedQuizzes();

  /// Sync local changes to server
  Future<Either<Failure, List<QuizEntity>>> syncLocalChanges();

  /// Check if there are pending local changes
  Future<Either<Failure, bool>> hasPendingChanges();
}
