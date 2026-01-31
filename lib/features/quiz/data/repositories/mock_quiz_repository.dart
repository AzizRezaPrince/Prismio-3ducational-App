import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/quiz_entity.dart';
import '../../domain/repositories/quiz_repository.dart';

/// Mock implementation of QuizRepository for demo mode
class MockQuizRepository implements QuizRepository {
  // Demo quizzes
  final List<QuizEntity> _demoQuizzes = [
    QuizEntity(
      id: 'quiz1',
      lessonId: '1',
      title: 'Data Structures Basics',
      description: 'Test your knowledge of fundamental data structures.',
      questions: const [
        QuizQuestion(
          id: 'q1',
          question:
              'What is the time complexity of accessing an element in an array by index?',
          choices: ['O(1)', 'O(n)', 'O(log n)', 'O(n²)'],
          correctIndex: 0,
          explanation:
              'Array access by index is O(1) because arrays use contiguous memory, allowing direct calculation of the memory address.',
          hint: 'Think about direct memory access.',
        ),
        QuizQuestion(
          id: 'q2',
          question:
              'Which data structure uses LIFO (Last In, First Out) principle?',
          choices: ['Queue', 'Stack', 'Array', 'Linked List'],
          correctIndex: 1,
          explanation:
              'A Stack follows LIFO - the last element pushed is the first one to be popped.',
          hint: 'Think about a stack of plates.',
        ),
        QuizQuestion(
          id: 'q3',
          question: 'What is the main advantage of linked lists over arrays?',
          choices: [
            'Faster access time',
            'Less memory usage',
            'Dynamic size',
            'Better cache locality',
          ],
          correctIndex: 2,
          explanation:
              'Linked lists can grow or shrink dynamically without needing to pre-allocate memory.',
          hint: 'Think about insertion and deletion.',
        ),
      ],
      timePerQuestion: 30,
      isApproved: true,
      createdBy: 'author1',
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
      updatedAt: DateTime.now(),
    ),
    QuizEntity(
      id: 'quiz2',
      lessonId: '4',
      title: 'Binary Trees Quiz',
      description: 'Test your understanding of binary trees and traversals.',
      questions: const [
        QuizQuestion(
          id: 'q1',
          question:
              'In a binary tree, what is the maximum number of children a node can have?',
          choices: ['1', '2', '3', 'Unlimited'],
          correctIndex: 1,
          explanation:
              'By definition, a binary tree allows each node to have at most 2 children (left and right).',
          hint: 'The name gives it away!',
        ),
        QuizQuestion(
          id: 'q2',
          question: 'Which traversal visits the root node first?',
          choices: ['Inorder', 'Preorder', 'Postorder', 'Level order'],
          correctIndex: 1,
          explanation:
              'Preorder traversal visits root, then left subtree, then right subtree.',
          hint: 'Pre means before.',
        ),
        QuizQuestion(
          id: 'q3',
          question: 'What is the height of a tree with only one node?',
          choices: ['-1', '0', '1', '2'],
          correctIndex: 1,
          explanation:
              'The height is the number of edges on the longest path from root to leaf. A single node has no edges, so height is 0.',
          hint: 'Height is the number of edges on the longest path.',
        ),
      ],
      timePerQuestion: 45,
      isApproved: true,
      createdBy: 'author2',
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      updatedAt: DateTime.now(),
    ),
    QuizEntity(
      id: 'quiz3',
      lessonId: '5',
      title: 'Sorting Algorithms',
      description: 'How well do you know sorting algorithms?',
      questions: const [
        QuizQuestion(
          id: 'q1',
          question: 'What is the average time complexity of QuickSort?',
          choices: ['O(n)', 'O(n log n)', 'O(n²)', 'O(log n)'],
          correctIndex: 1,
          explanation:
              'QuickSort has an average time complexity of O(n log n) due to its divide-and-conquer approach.',
          hint: 'It uses divide and conquer.',
        ),
        QuizQuestion(
          id: 'q2',
          question: 'Which sorting algorithm is stable by default?',
          choices: ['QuickSort', 'HeapSort', 'MergeSort', 'SelectionSort'],
          correctIndex: 2,
          explanation:
              'MergeSort is stable - it preserves the relative order of equal elements.',
          hint: 'It preserves the relative order of equal elements.',
        ),
      ],
      timePerQuestion: 30,
      isApproved: true,
      createdBy: 'author1',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      updatedAt: DateTime.now(),
    ),
  ];

  final List<QuizAttemptEntity> _attempts = [];

  @override
  Future<Either<Failure, QuizEntity>> getQuizById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final quiz = _demoQuizzes.firstWhere((q) => q.id == id);
      return Right(quiz);
    } catch (e) {
      return Left(FirestoreFailure.documentNotFound());
    }
  }

  @override
  Future<Either<Failure, List<QuizEntity>>> getQuizzesForLesson(
    String lessonId,
  ) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final quizzes = _demoQuizzes.where((q) => q.lessonId == lessonId).toList();
    return Right(quizzes);
  }

  @override
  Future<Either<Failure, List<QuizEntity>>> getApprovedQuizzes({
    int limit = 20,
    String? lastDocumentId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return Right(_demoQuizzes.where((q) => q.isApproved).take(limit).toList());
  }

  @override
  Future<Either<Failure, List<QuizEntity>>> getPendingQuizzes() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return Right(_demoQuizzes.where((q) => !q.isApproved).toList());
  }

  @override
  Future<Either<Failure, List<QuizQuestion>>> generateQuizQuestions({
    required String lessonId,
    required String lessonContent,
    int questionCount = 5,
    String difficulty = 'medium',
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    // Return demo generated questions
    return const Right([
      QuizQuestion(
        id: 'gen1',
        question: 'What is the main purpose of data structures?',
        choices: [
          'To make code look complex',
          'To organize and store data efficiently',
          'To use more memory',
          'To slow down programs',
        ],
        correctIndex: 1,
        explanation:
            'Data structures are designed to organize and store data efficiently for optimal access and modification.',
        hint: 'Think about efficiency.',
      ),
      QuizQuestion(
        id: 'gen2',
        question: 'Which is NOT a linear data structure?',
        choices: ['Array', 'Stack', 'Binary Tree', 'Queue'],
        correctIndex: 2,
        explanation:
            'A Binary Tree is a hierarchical (non-linear) data structure, while arrays, stacks, and queues are linear.',
        hint: 'One of these has a hierarchical structure.',
      ),
    ]);
  }

  @override
  Future<Either<Failure, QuizEntity>> createQuiz(QuizEntity quiz) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return Right(quiz);
  }

  @override
  Future<Either<Failure, QuizEntity>> updateQuiz(QuizEntity quiz) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return Right(quiz);
  }

  @override
  Future<Either<Failure, void>> approveQuiz({
    required String quizId,
    required String approverId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> rejectQuiz({
    required String quizId,
    required String reason,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> deleteQuiz(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return const Right(null);
  }

  @override
  Future<Either<Failure, QuizAttemptEntity>> submitQuizAttempt({
    required String quizId,
    required String lessonId,
    required String userId,
    required List<QuizAnswer> answers,
    required int timeSpent,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final quiz = _demoQuizzes.firstWhere((q) => q.id == quizId);
    int correctAnswers = 0;

    for (int i = 0; i < answers.length && i < quiz.questions.length; i++) {
      if (answers[i].selectedIndex == quiz.questions[i].correctIndex) {
        correctAnswers++;
      }
    }

    final score = (correctAnswers / quiz.questions.length * 100).round();

    final attempt = QuizAttemptEntity(
      id: 'attempt_${DateTime.now().millisecondsSinceEpoch}',
      quizId: quizId,
      lessonId: lessonId,
      userId: userId,
      answers: answers,
      score: score,
      totalQuestions: quiz.questions.length,
      timeSpent: timeSpent,
      startedAt: DateTime.now().subtract(Duration(seconds: timeSpent)),
      completedAt: DateTime.now(),
    );

    _attempts.add(attempt);
    return Right(attempt);
  }

  @override
  Future<Either<Failure, List<QuizAttemptEntity>>> getUserQuizAttempts(
    String userId, {
    String? lessonId,
    int limit = 20,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    var attempts = _attempts.where((a) => a.userId == userId);
    if (lessonId != null) {
      attempts = attempts.where((a) => a.lessonId == lessonId);
    }
    return Right(attempts.take(limit).toList());
  }

  @override
  Future<Either<Failure, QuizAttemptEntity>> getQuizAttemptById(
    String id,
  ) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final attempt = _attempts.firstWhere((a) => a.id == id);
      return Right(attempt);
    } catch (e) {
      return Left(FirestoreFailure.documentNotFound());
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getQuizStatistics(
    String quizId,
  ) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final quizAttempts = _attempts.where((a) => a.quizId == quizId).toList();

    if (quizAttempts.isEmpty) {
      return const Right({
        'totalAttempts': 0,
        'averageScore': 0.0,
        'highestScore': 0,
        'lowestScore': 0,
      });
    }

    final scores = quizAttempts.map((a) => a.score).toList();
    return Right({
      'totalAttempts': quizAttempts.length,
      'averageScore': scores.reduce((a, b) => a + b) / scores.length,
      'highestScore': scores.reduce((a, b) => a > b ? a : b),
      'lowestScore': scores.reduce((a, b) => a < b ? a : b),
    });
  }

  // ============ QUIZ EDITOR METHODS ============

  @override
  Future<Either<Failure, QuizEntity>> updateQuestion({
    required String quizId,
    required int questionIndex,
    required QuizQuestion updatedQuestion,
    required String editorId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final quizIndex = _demoQuizzes.indexWhere((q) => q.id == quizId);
      if (quizIndex == -1) {
        return Left(FirestoreFailure.documentNotFound());
      }
      final quiz = _demoQuizzes[quizIndex];
      final questions = List<QuizQuestion>.from(quiz.questions);
      questions[questionIndex] = updatedQuestion;
      final updated = quiz.copyWith(
        questions: questions,
        lastEditedBy: editorId,
      );
      _demoQuizzes[quizIndex] = updated;
      return Right(updated);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, QuizEntity>> addQuestion({
    required String quizId,
    required QuizQuestion newQuestion,
    required String editorId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final quizIndex = _demoQuizzes.indexWhere((q) => q.id == quizId);
      if (quizIndex == -1) {
        return Left(FirestoreFailure.documentNotFound());
      }
      final quiz = _demoQuizzes[quizIndex];
      final questions = List<QuizQuestion>.from(quiz.questions)
        ..add(newQuestion);
      final updated = quiz.copyWith(
        questions: questions,
        lastEditedBy: editorId,
      );
      _demoQuizzes[quizIndex] = updated;
      return Right(updated);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, QuizEntity>> deleteQuestion({
    required String quizId,
    required int questionIndex,
    required String editorId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final quizIndex = _demoQuizzes.indexWhere((q) => q.id == quizId);
      if (quizIndex == -1) {
        return Left(FirestoreFailure.documentNotFound());
      }
      final quiz = _demoQuizzes[quizIndex];
      final questions = List<QuizQuestion>.from(quiz.questions)
        ..removeAt(questionIndex);
      final updated = quiz.copyWith(
        questions: questions,
        lastEditedBy: editorId,
      );
      _demoQuizzes[quizIndex] = updated;
      return Right(updated);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, QuizEntity>> reorderQuestions({
    required String quizId,
    required List<int> newOrder,
    required String editorId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final quizIndex = _demoQuizzes.indexWhere((q) => q.id == quizId);
      if (quizIndex == -1) {
        return Left(FirestoreFailure.documentNotFound());
      }
      final quiz = _demoQuizzes[quizIndex];
      final reordered = newOrder.map((i) => quiz.questions[i]).toList();
      final updated = quiz.copyWith(
        questions: reordered,
        lastEditedBy: editorId,
      );
      _demoQuizzes[quizIndex] = updated;
      return Right(updated);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  // ============ QUIZ LIFECYCLE METHODS ============

  @override
  Future<Either<Failure, QuizEntity>> submitForReview({
    required String quizId,
    required String submitterId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final quizIndex = _demoQuizzes.indexWhere((q) => q.id == quizId);
      if (quizIndex == -1) {
        return Left(FirestoreFailure.documentNotFound());
      }
      final quiz = _demoQuizzes[quizIndex];
      final updated = quiz.copyWith(
        status: QuizStatus.review,
        lastEditedBy: submitterId,
      );
      _demoQuizzes[quizIndex] = updated;
      return Right(updated);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, QuizEntity>> publishQuiz({
    required String quizId,
    required String approverId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final quizIndex = _demoQuizzes.indexWhere((q) => q.id == quizId);
      if (quizIndex == -1) {
        return Left(FirestoreFailure.documentNotFound());
      }
      final quiz = _demoQuizzes[quizIndex];
      final updated = quiz.copyWith(
        status: QuizStatus.published,
        isApproved: true,
        approvedBy: approverId,
        approvedAt: DateTime.now(),
      );
      _demoQuizzes[quizIndex] = updated;
      return Right(updated);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, QuizEntity>> unpublishQuiz({
    required String quizId,
    required String editorId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final quizIndex = _demoQuizzes.indexWhere((q) => q.id == quizId);
      if (quizIndex == -1) {
        return Left(FirestoreFailure.documentNotFound());
      }
      final quiz = _demoQuizzes[quizIndex];
      final updated = quiz.copyWith(
        status: QuizStatus.draft,
        isApproved: false,
        lastEditedBy: editorId,
      );
      _demoQuizzes[quizIndex] = updated;
      return Right(updated);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, QuizEntity>> archiveQuiz({
    required String quizId,
    required String editorId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final quizIndex = _demoQuizzes.indexWhere((q) => q.id == quizId);
      if (quizIndex == -1) {
        return Left(FirestoreFailure.documentNotFound());
      }
      final quiz = _demoQuizzes[quizIndex];
      final updated = quiz.copyWith(
        status: QuizStatus.archived,
        lastEditedBy: editorId,
      );
      _demoQuizzes[quizIndex] = updated;
      return Right(updated);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, QuizEntity>> duplicateQuiz({
    required String quizId,
    required String creatorId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final quiz = _demoQuizzes.firstWhere((q) => q.id == quizId);
      final duplicated = quiz.copyWith(
        id: 'quiz_${DateTime.now().millisecondsSinceEpoch}',
        title: '${quiz.title} (Copy)',
        status: QuizStatus.draft,
        isApproved: false,
        createdBy: creatorId,
        createdAt: DateTime.now(),
      );
      _demoQuizzes.add(duplicated);
      return Right(duplicated);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  // ============ QUIZ STATUS QUERY METHODS ============

  @override
  Future<Either<Failure, List<QuizEntity>>> getQuizzesByStatus(
    QuizStatus status, {
    int limit = 20,
    String? lastDocumentId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return Right(
      _demoQuizzes.where((q) => q.status == status).take(limit).toList(),
    );
  }

  @override
  Future<Either<Failure, List<QuizEntity>>> getDraftQuizzes({
    String? createdBy,
    int limit = 20,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    var quizzes = _demoQuizzes.where((q) => q.status == QuizStatus.draft);
    if (createdBy != null) {
      quizzes = quizzes.where((q) => q.createdBy == createdBy);
    }
    return Right(quizzes.take(limit).toList());
  }

  @override
  Future<Either<Failure, List<QuizEntity>>> getReviewQuizzes({
    int limit = 20,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return Right(
      _demoQuizzes
          .where((q) => q.status == QuizStatus.review)
          .take(limit)
          .toList(),
    );
  }

  @override
  Future<Either<Failure, List<QuizEntity>>> getPublishedQuizzes({
    String? lessonId,
    int limit = 20,
    String? lastDocumentId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    var quizzes = _demoQuizzes.where((q) => q.status == QuizStatus.published);
    if (lessonId != null) {
      quizzes = quizzes.where((q) => q.lessonId == lessonId);
    }
    return Right(quizzes.take(limit).toList());
  }

  @override
  Future<Either<Failure, List<QuizEntity>>> getQuizzesByAuthor(
    String authorId, {
    QuizStatus? status,
    int limit = 20,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));
    var quizzes = _demoQuizzes.where((q) => q.createdBy == authorId);
    if (status != null) {
      quizzes = quizzes.where((q) => q.status == status);
    }
    return Right(quizzes.take(limit).toList());
  }

  // ============ OFFLINE SYNC METHODS ============

  @override
  Future<Either<Failure, void>> cacheQuizLocally(QuizEntity quiz) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return const Right(null);
  }

  @override
  Future<Either<Failure, List<QuizEntity>>> getCachedQuizzes() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return Right(_demoQuizzes);
  }

  @override
  Future<Either<Failure, List<QuizEntity>>> syncLocalChanges() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return Right(_demoQuizzes);
  }

  @override
  Future<Either<Failure, bool>> hasPendingChanges() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return const Right(false);
  }
}
