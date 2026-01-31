import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/quiz_entity.dart';
import '../repositories/quiz_repository.dart';

// ============ GENERATE QUIZ QUESTIONS USE CASE ============

/// Generate quiz questions from lesson content using AI
class GenerateQuizQuestions
    implements UseCase<List<QuizQuestion>, GenerateQuizQuestionsParams> {
  final QuizRepository repository;

  GenerateQuizQuestions(this.repository);

  @override
  Future<Either<Failure, List<QuizQuestion>>> call(
    GenerateQuizQuestionsParams params,
  ) {
    return repository.generateQuizQuestions(
      lessonId: params.lessonId,
      lessonContent: params.lessonContent,
      questionCount: params.questionCount,
      difficulty: params.difficulty,
    );
  }
}

class GenerateQuizQuestionsParams {
  final String lessonId;
  final String lessonContent;
  final int questionCount;
  final String difficulty;

  const GenerateQuizQuestionsParams({
    required this.lessonId,
    required this.lessonContent,
    required this.questionCount,
    required this.difficulty,
  });
}

// ============ GET QUIZ BY ID USE CASE ============

/// Use case for retrieving a quiz by ID
class GetQuizById implements UseCase<QuizEntity, String> {
  final QuizRepository repository;

  GetQuizById(this.repository);

  @override
  Future<Either<Failure, QuizEntity>> call(String quizId) {
    return repository.getQuizById(quizId);
  }
}

// ============ GET QUIZZES BY LESSON USE CASE ============

/// Use case for retrieving all quizzes for a lesson
class GetQuizzesForLesson implements UseCase<List<QuizEntity>, String> {
  final QuizRepository repository;

  GetQuizzesForLesson(this.repository);

  @override
  Future<Either<Failure, List<QuizEntity>>> call(String lessonId) {
    return repository.getQuizzesForLesson(lessonId);
  }
}

// ============ SUBMIT QUIZ ATTEMPT USE CASE ============

/// Use case for submitting a completed quiz attempt
class SubmitQuizAttempt
    implements UseCase<QuizAttemptEntity, SubmitQuizAttemptParams> {
  final QuizRepository repository;

  SubmitQuizAttempt(this.repository);

  @override
  Future<Either<Failure, QuizAttemptEntity>> call(
    SubmitQuizAttemptParams params,
  ) {
    return repository.submitQuizAttempt(
      quizId: params.quizId,
      lessonId: params.lessonId,
      userId: params.userId,
      answers: params.answers,
      timeSpent: params.timeSpent,
    );
  }
}

class SubmitQuizAttemptParams {
  final String quizId;
  final String lessonId;
  final String userId;
  final List<QuizAnswer> answers;
  final int timeSpent;

  const SubmitQuizAttemptParams({
    required this.quizId,
    required this.lessonId,
    required this.userId,
    required this.answers,
    required this.timeSpent,
  });
}

// ============ GET APPROVED QUIZZES USE CASE ============

/// Use case for retrieving all published/approved quizzes
class GetApprovedQuizzes
    implements UseCase<List<QuizEntity>, ApprovedQuizzesParams> {
  final QuizRepository repository;

  GetApprovedQuizzes(this.repository);

  @override
  Future<Either<Failure, List<QuizEntity>>> call(ApprovedQuizzesParams params) {
    return repository.getApprovedQuizzes(
      limit: params.limit,
      lastDocumentId: params.lastDocumentId,
    );
  }
}

class ApprovedQuizzesParams {
  final int limit;
  final String? lastDocumentId;

  const ApprovedQuizzesParams({this.limit = 20, this.lastDocumentId});
}

// ============ SUBMIT FOR REVIEW USE CASE ============

/// Use case for submitting a quiz for review (DRAFT -> REVIEW)
class SubmitQuizForReview
    implements UseCase<QuizEntity, SubmitForReviewParams> {
  final QuizRepository repository;

  SubmitQuizForReview(this.repository);

  @override
  Future<Either<Failure, QuizEntity>> call(SubmitForReviewParams params) {
    return repository.submitForReview(
      quizId: params.quizId,
      submitterId: params.submitterId,
    );
  }
}

class SubmitForReviewParams {
  final String quizId;
  final String submitterId;

  const SubmitForReviewParams({
    required this.quizId,
    required this.submitterId,
  });
}

// ============ PUBLISH QUIZ USE CASE ============

/// Use case for publishing a quiz (REVIEW -> PUBLISHED)
class PublishQuiz implements UseCase<QuizEntity, PublishQuizParams> {
  final QuizRepository repository;

  PublishQuiz(this.repository);

  @override
  Future<Either<Failure, QuizEntity>> call(PublishQuizParams params) {
    return repository.publishQuiz(
      quizId: params.quizId,
      approverId: params.approverId,
    );
  }
}

class PublishQuizParams {
  final String quizId;
  final String approverId;

  const PublishQuizParams({required this.quizId, required this.approverId});
}

// ============ ARCHIVE QUIZ USE CASE ============

/// Use case for archiving a quiz
class ArchiveQuiz implements UseCase<QuizEntity, ArchiveQuizParams> {
  final QuizRepository repository;

  ArchiveQuiz(this.repository);

  @override
  Future<Either<Failure, QuizEntity>> call(ArchiveQuizParams params) {
    return repository.archiveQuiz(
      quizId: params.quizId,
      editorId: params.editorId,
    );
  }
}

class ArchiveQuizParams {
  final String quizId;
  final String editorId;

  const ArchiveQuizParams({required this.quizId, required this.editorId});
}

// ============ DELETE QUIZ USE CASE ============

/// Use case for permanently deleting a quiz
class DeleteQuiz implements UseCase<void, String> {
  final QuizRepository repository;

  DeleteQuiz(this.repository);

  @override
  Future<Either<Failure, void>> call(String quizId) {
    return repository.deleteQuiz(quizId);
  }
}

// ============ GET USER QUIZ ATTEMPTS USE CASE ============

/// Use case for retrieving user's quiz attempts
class GetUserQuizAttempts
    implements UseCase<List<QuizAttemptEntity>, GetUserAttemptsParams> {
  final QuizRepository repository;

  GetUserQuizAttempts(this.repository);

  @override
  Future<Either<Failure, List<QuizAttemptEntity>>> call(
    GetUserAttemptsParams params,
  ) {
    return repository.getUserQuizAttempts(
      params.userId,
      lessonId: params.lessonId,
      limit: params.limit,
    );
  }
}

class GetUserAttemptsParams {
  final String userId;
  final String? lessonId;
  final int limit;

  const GetUserAttemptsParams({
    required this.userId,
    this.lessonId,
    this.limit = 20,
  });
}

// ============ GET QUIZ STATISTICS USE CASE ============

/// Use case for retrieving quiz statistics
class GetQuizStatistics implements UseCase<Map<String, dynamic>, String> {
  final QuizRepository repository;

  GetQuizStatistics(this.repository);

  @override
  Future<Either<Failure, Map<String, dynamic>>> call(String quizId) {
    return repository.getQuizStatistics(quizId);
  }
}
