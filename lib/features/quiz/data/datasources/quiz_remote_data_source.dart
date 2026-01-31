import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/quiz_entity.dart';
import '../models/quiz_model.dart';

/// Remote data source for quiz operations using Firebase Firestore
abstract class QuizRemoteDataSource {
  /// Get quiz by ID
  Future<QuizModel> getQuizById(String id);

  /// Get quizzes for a lesson
  Future<List<QuizModel>> getQuizzesForLesson(String lessonId);

  /// Get all approved/published quizzes (paginated)
  Future<List<QuizModel>> getApprovedQuizzes({
    int limit = 20,
    String? lastDocumentId,
  });

  /// Get pending quizzes for approval (teacher/admin)
  Future<List<QuizModel>> getPendingQuizzes();

  /// Get quizzes by status
  Future<List<QuizModel>> getQuizzesByStatus(String status, {int limit = 50});

  /// Get draft quizzes (teacher/admin)
  Future<List<QuizModel>> getDraftQuizzes();

  /// Get quizzes in review status (teacher/admin)
  Future<List<QuizModel>> getReviewQuizzes({int limit = 20});

  /// Get quizzes created by a specific user (teacher/admin)
  Future<List<QuizModel>> getQuizzesByAuthor(String authorId, {String? status});

  /// Create a new quiz
  Future<QuizModel> createQuiz(QuizModel quiz);

  /// Update quiz
  Future<QuizModel> updateQuiz(QuizModel quiz);

  /// Update single question in quiz
  Future<QuizModel> updateQuestion({
    required String quizId,
    required int questionIndex,
    required QuizQuestionModel updatedQuestion,
  });

  /// Add question to quiz
  Future<QuizModel> addQuestion({
    required String quizId,
    required QuizQuestionModel newQuestion,
  });

  /// Delete question from quiz
  Future<QuizModel> deleteQuestion({
    required String quizId,
    required int questionIndex,
  });

  /// Reorder questions
  Future<QuizModel> reorderQuestions({
    required String quizId,
    required List<int> newOrder,
  });

  /// Submit quiz for review (DRAFT -> REVIEW)
  Future<QuizModel> submitForReview(String quizId);

  /// Publish quiz (REVIEW -> PUBLISHED)
  Future<QuizModel> publishQuiz(String quizId);

  /// Unpublish quiz (PUBLISHED -> DRAFT)
  Future<QuizModel> unpublishQuiz(String quizId);

  /// Archive quiz
  Future<QuizModel> archiveQuiz(String quizId);

  /// Delete quiz
  Future<void> deleteQuiz(String id);

  /// Duplicate quiz (creates a new draft copy)
  Future<QuizModel> duplicateQuiz({
    required String quizId,
    required String creatorId,
  });

  /// Submit quiz attempt
  Future<QuizAttemptModel> submitQuizAttempt(QuizAttemptModel attempt);

  /// Get user's quiz attempts
  Future<List<QuizAttemptModel>> getUserQuizAttempts(
    String userId, {
    String? lessonId,
    int limit = 20,
  });

  /// Get quiz attempt by ID
  Future<QuizAttemptModel> getQuizAttemptById(String id);

  /// Get quiz statistics
  Future<Map<String, dynamic>> getQuizStatistics(String quizId);
}

/// Implementation of QuizRemoteDataSource using Firebase Firestore
class QuizRemoteDataSourceImpl implements QuizRemoteDataSource {
  final FirebaseFirestore _firestore;

  static const String _quizzesCollection = 'quizzes';
  static const String _attemptsCollection = 'quizAttempts';

  QuizRemoteDataSourceImpl(this._firestore);

  @override
  Future<QuizModel> getQuizById(String id) async {
    try {
      final doc = await _firestore.collection(_quizzesCollection).doc(id).get();

      if (!doc.exists) {
        throw Exception('Quiz not found');
      }

      return QuizModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to fetch quiz: $e');
    }
  }

  @override
  Future<List<QuizModel>> getQuizzesForLesson(String lessonId) async {
    try {
      final query = await _firestore
          .collection(_quizzesCollection)
          .where('lessonId', isEqualTo: lessonId)
          .where('status', isEqualTo: 'published')
          .orderBy('createdAt', descending: true)
          .get();

      return query.docs.map((doc) => QuizModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to fetch quizzes for lesson: $e');
    }
  }

  @override
  Future<List<QuizModel>> getApprovedQuizzes({
    int limit = 20,
    String? lastDocumentId,
  }) async {
    try {
      var query = _firestore
          .collection(_quizzesCollection)
          .where('status', isEqualTo: 'published')
          .orderBy('createdAt', descending: true)
          .limit(limit + 1);

      if (lastDocumentId != null) {
        final lastDoc = await _firestore
            .collection(_quizzesCollection)
            .doc(lastDocumentId)
            .get();
        query = query.startAfterDocument(lastDoc);
      }

      final snapshot = await query.get();
      return snapshot.docs
          .take(limit)
          .map((doc) => QuizModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch approved quizzes: $e');
    }
  }

  @override
  Future<List<QuizModel>> getPendingQuizzes() async {
    try {
      final query = await _firestore
          .collection(_quizzesCollection)
          .where('status', isEqualTo: 'review')
          .orderBy('createdAt', descending: true)
          .get();

      return query.docs.map((doc) => QuizModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to fetch pending quizzes: $e');
    }
  }

  @override
  Future<List<QuizModel>> getQuizzesByStatus(
    String status, {
    int limit = 50,
  }) async {
    try {
      final query = await _firestore
          .collection(_quizzesCollection)
          .where('status', isEqualTo: status)
          .orderBy('createdAt', descending: true)
          .limit(limit)
          .get();

      return query.docs.map((doc) => QuizModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to fetch quizzes by status: $e');
    }
  }

  @override
  Future<List<QuizModel>> getDraftQuizzes() async {
    try {
      final query = await _firestore
          .collection(_quizzesCollection)
          .where('status', isEqualTo: 'draft')
          .orderBy('createdAt', descending: true)
          .get();

      return query.docs.map((doc) => QuizModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to fetch draft quizzes: $e');
    }
  }

  @override
  Future<List<QuizModel>> getReviewQuizzes({int limit = 20}) async {
    try {
      final query = await _firestore
          .collection(_quizzesCollection)
          .where('status', isEqualTo: 'review')
          .orderBy('createdAt', descending: true)
          .limit(limit)
          .get();

      return query.docs.map((doc) => QuizModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to fetch review quizzes: $e');
    }
  }

  @override
  Future<List<QuizModel>> getQuizzesByAuthor(
    String authorId, {
    String? status,
  }) async {
    try {
      var query = _firestore
          .collection(_quizzesCollection)
          .where('createdBy', isEqualTo: authorId)
          .orderBy('createdAt', descending: true);

      if (status != null) {
        query = query.where('status', isEqualTo: status);
      }

      final snapshot = await query.get();
      return snapshot.docs.map((doc) => QuizModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to fetch author quizzes: $e');
    }
  }

  @override
  Future<QuizModel> createQuiz(QuizModel quiz) async {
    try {
      final docRef = _firestore.collection(_quizzesCollection).doc();
      final quizWithId = quiz.copyWith(id: docRef.id);

      await docRef.set(quizWithId.toMap());
      return quizWithId;
    } catch (e) {
      throw Exception('Failed to create quiz: $e');
    }
  }

  @override
  Future<QuizModel> updateQuiz(QuizModel quiz) async {
    try {
      await _firestore
          .collection(_quizzesCollection)
          .doc(quiz.id)
          .set(quiz.toMap(), SetOptions(merge: true));

      return quiz;
    } catch (e) {
      throw Exception('Failed to update quiz: $e');
    }
  }

  @override
  Future<QuizModel> updateQuestion({
    required String quizId,
    required int questionIndex,
    required QuizQuestionModel updatedQuestion,
  }) async {
    try {
      final quiz = await getQuizById(quizId);
      final questions = [...quiz.questions];

      if (questionIndex >= 0 && questionIndex < questions.length) {
        questions[questionIndex] = updatedQuestion;
      }

      final updated = quiz.copyWith(
        questions: questions,
        updatedAt: DateTime.now(),
      );
      return updateQuiz(updated);
    } catch (e) {
      throw Exception('Failed to update question: $e');
    }
  }

  @override
  Future<QuizModel> addQuestion({
    required String quizId,
    required QuizQuestionModel newQuestion,
  }) async {
    try {
      final quiz = await getQuizById(quizId);
      final questions = [...quiz.questions, newQuestion];

      final updated = quiz.copyWith(
        questions: questions,
        updatedAt: DateTime.now(),
      );
      return updateQuiz(updated);
    } catch (e) {
      throw Exception('Failed to add question: $e');
    }
  }

  @override
  Future<QuizModel> deleteQuestion({
    required String quizId,
    required int questionIndex,
  }) async {
    try {
      final quiz = await getQuizById(quizId);
      final questions = [...quiz.questions];

      if (questionIndex >= 0 && questionIndex < questions.length) {
        questions.removeAt(questionIndex);
      }

      final updated = quiz.copyWith(
        questions: questions,
        updatedAt: DateTime.now(),
      );
      return updateQuiz(updated);
    } catch (e) {
      throw Exception('Failed to delete question: $e');
    }
  }

  @override
  Future<QuizModel> reorderQuestions({
    required String quizId,
    required List<int> newOrder,
  }) async {
    try {
      final quiz = await getQuizById(quizId);
      final currentQuestions = [...quiz.questions];
      final reorderedQuestions = <QuizQuestion>[];

      for (int index in newOrder) {
        if (index >= 0 && index < currentQuestions.length) {
          reorderedQuestions.add(currentQuestions[index]);
        }
      }

      final updated = quiz.copyWith(
        questions: reorderedQuestions,
        updatedAt: DateTime.now(),
      );
      return updateQuiz(updated);
    } catch (e) {
      throw Exception('Failed to reorder questions: $e');
    }
  }

  @override
  Future<QuizModel> submitForReview(String quizId) async {
    try {
      final quiz = await getQuizById(quizId);
      final updated = quiz.copyWith(
        status: QuizStatus.review,
        updatedAt: DateTime.now(),
      );
      return updateQuiz(updated);
    } catch (e) {
      throw Exception('Failed to submit quiz for review: $e');
    }
  }

  @override
  Future<QuizModel> publishQuiz(String quizId) async {
    try {
      final quiz = await getQuizById(quizId);
      final updated = quiz.copyWith(
        status: QuizStatus.published,
        isApproved: true,
        approvedAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      return updateQuiz(updated);
    } catch (e) {
      throw Exception('Failed to publish quiz: $e');
    }
  }

  @override
  Future<QuizModel> unpublishQuiz(String quizId) async {
    try {
      final quiz = await getQuizById(quizId);
      final updated = quiz.copyWith(
        status: QuizStatus.draft,
        updatedAt: DateTime.now(),
      );
      return updateQuiz(updated);
    } catch (e) {
      throw Exception('Failed to unpublish quiz: $e');
    }
  }

  @override
  Future<QuizModel> archiveQuiz(String quizId) async {
    try {
      final quiz = await getQuizById(quizId);
      final updated = quiz.copyWith(
        status: QuizStatus.archived,
        updatedAt: DateTime.now(),
      );
      return updateQuiz(updated);
    } catch (e) {
      throw Exception('Failed to archive quiz: $e');
    }
  }

  @override
  Future<void> deleteQuiz(String id) async {
    try {
      await _firestore.collection(_quizzesCollection).doc(id).delete();
    } catch (e) {
      throw Exception('Failed to delete quiz: $e');
    }
  }

  @override
  Future<QuizModel> duplicateQuiz({
    required String quizId,
    required String creatorId,
  }) async {
    try {
      final original = await getQuizById(quizId);

      final duplicate = QuizModel(
        id: '', // Will be set on creation
        lessonId: original.lessonId,
        title: '${original.title} (Copy)',
        description: original.description,
        questions: original.questions,
        timePerQuestion: original.timePerQuestion,
        status: QuizStatus.draft,
        isApproved: false,
        approvedBy: null,
        approvedAt: null,
        createdBy: creatorId,
        createdByAI: false, // Duplicated quiz is manually created
        lastEditedBy: null,
        lastEditedAt: null,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        attemptCount: 0,
        averageScore: 0.0,
      );

      return createQuiz(duplicate);
    } catch (e) {
      throw Exception('Failed to duplicate quiz: $e');
    }
  }

  @override
  Future<QuizAttemptModel> submitQuizAttempt(QuizAttemptModel attempt) async {
    try {
      final docRef = _firestore.collection(_attemptsCollection).doc();
      final attemptWithId = QuizAttemptModel(
        id: docRef.id,
        quizId: attempt.quizId,
        lessonId: attempt.lessonId,
        userId: attempt.userId,
        answers: attempt.answers,
        score: attempt.score,
        totalQuestions: attempt.totalQuestions,
        timeSpent: attempt.timeSpent,
        startedAt: attempt.startedAt,
        completedAt: attempt.completedAt,
      );

      await docRef.set(attemptWithId.toMap());
      return attemptWithId;
    } catch (e) {
      throw Exception('Failed to submit quiz attempt: $e');
    }
  }

  @override
  Future<List<QuizAttemptModel>> getUserQuizAttempts(
    String userId, {
    String? lessonId,
    int limit = 20,
  }) async {
    try {
      var query = _firestore
          .collection(_attemptsCollection)
          .where('userId', isEqualTo: userId)
          .orderBy('completedAt', descending: true)
          .limit(limit);

      if (lessonId != null) {
        query = query.where('lessonId', isEqualTo: lessonId);
      }

      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) => QuizAttemptModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch user attempts: $e');
    }
  }

  @override
  Future<QuizAttemptModel> getQuizAttemptById(String id) async {
    try {
      final doc = await _firestore
          .collection(_attemptsCollection)
          .doc(id)
          .get();

      if (!doc.exists) {
        throw Exception('Attempt not found');
      }

      return QuizAttemptModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to fetch attempt: $e');
    }
  }

  @override
  Future<Map<String, dynamic>> getQuizStatistics(String quizId) async {
    try {
      final attempts = await _firestore
          .collection(_attemptsCollection)
          .where('quizId', isEqualTo: quizId)
          .get();

      if (attempts.docs.isEmpty) {
        return {'totalAttempts': 0, 'averageScore': 0.0, 'passRate': 0.0};
      }

      int totalAttempts = attempts.docs.length;
      double totalScore = 0;
      int passCount = 0;

      for (var doc in attempts.docs) {
        final attempt = QuizAttemptModel.fromFirestore(doc);
        totalScore += attempt.percentage;
        if (attempt.passed) passCount++;
      }

      return {
        'totalAttempts': totalAttempts,
        'averageScore': totalScore / totalAttempts,
        'passRate': (passCount / totalAttempts) * 100,
      };
    } catch (e) {
      throw Exception('Failed to fetch quiz statistics: $e');
    }
  }
}
