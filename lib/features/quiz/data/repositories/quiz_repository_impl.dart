import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/quiz_entity.dart';
import '../../domain/repositories/quiz_repository.dart';
import '../models/quiz_model.dart';

/// Implementation of QuizRepository using Firebase and Gemini AI
class QuizRepositoryImpl implements QuizRepository {
  final FirebaseFirestore _firestore;
  final NetworkInfo _networkInfo;
  final GenerativeModel? _geminiModel;
  final FirebaseAuth _auth;
  final Uuid _uuid = const Uuid();

  QuizRepositoryImpl({
    required FirebaseFirestore firestore,
    required NetworkInfo networkInfo,
    GenerativeModel? geminiModel,
    FirebaseAuth? auth,
  }) : _firestore = firestore,
       _networkInfo = networkInfo,
       _geminiModel = geminiModel,
       _auth = auth ?? FirebaseAuth.instance;

  CollectionReference get _quizzesCollection =>
      _firestore.collection(AppConstants.quizzesCollection);

  CollectionReference get _attemptsCollection =>
      _firestore.collection('quiz_attempts');

  @override
  Future<Either<Failure, QuizEntity>> getQuizById(String id) async {
    try {
      final doc = await _quizzesCollection.doc(id).get();
      if (!doc.exists) {
        return Left(FirestoreFailure.documentNotFound());
      }

      return Right(QuizModel.fromFirestore(doc));
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<QuizEntity>>> getQuizzesForLesson(
    String lessonId,
  ) async {
    try {
      final snapshot = await _quizzesCollection
          .where('lessonId', isEqualTo: lessonId)
          .where('isApproved', isEqualTo: true)
          .get();

      final quizzes = snapshot.docs
          .map((doc) => QuizModel.fromFirestore(doc))
          .toList();

      return Right(quizzes);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<QuizEntity>>> getApprovedQuizzes({
    int limit = 20,
    String? lastDocumentId,
  }) async {
    try {
      // Debug: Check authentication
      final currentUser = _auth.currentUser;
      debugPrint('DEBUG: getApprovedQuizzes called');
      debugPrint('DEBUG: Current user: ${currentUser?.uid ?? "NOT AUTHENTICATED"}');
      
      if (currentUser == null) {
        debugPrint('DEBUG: User not authenticated, returning empty list');
        return const Right([]); // Return empty list instead of error for unauthenticated users
      }
      
      // Simple query without orderBy to avoid index requirement
      debugPrint('DEBUG: Querying quizzes collection...');
      final snapshot = await _quizzesCollection.get();
      
      debugPrint('DEBUG: Got ${snapshot.docs.length} documents');
      
      final quizzes = snapshot.docs
          .map((doc) {
            debugPrint('DEBUG: Processing doc ${doc.id}');
            return QuizModel.fromFirestore(doc);
          })
          .toList();
      
      debugPrint('DEBUG: Returning ${quizzes.length} quizzes');
      return Right(quizzes);
    } on FirebaseException catch (e) {
      debugPrint('DEBUG: FirebaseException: ${e.message}');
      debugPrint('DEBUG: Firebase error code: ${e.code}');
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      debugPrint('DEBUG: Exception: $e');
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<QuizEntity>>> getPendingQuizzes() async {
    try {
      final snapshot = await _quizzesCollection
          .where('isApproved', isEqualTo: false)
          .orderBy('createdAt', descending: true)
          .get();

      final quizzes = snapshot.docs
          .map((doc) => QuizModel.fromFirestore(doc))
          .toList();

      return Right(quizzes);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<QuizQuestion>>> generateQuizQuestions({
    required String lessonId,
    required String lessonContent,
    int questionCount = 5,
    String difficulty = 'medium',
  }) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      if (_geminiModel == null) {
        return const Left(AIFailure(message: 'AI service not configured'));
      }

      // IMPORTANT: AI generates DRAFT questions only - never auto-publish
      // All AI-generated quizzes must go through teacher/admin review before publishing
      final prompt =
          '''
You are an educational quiz generator for CSE (Computer Science & Engineering) students.
IMPORTANT: These questions are for DRAFT review only - they will be reviewed and edited by teachers before being published to students.

Generate $questionCount multiple-choice questions based on the following lesson content. 
Difficulty level: $difficulty

Lesson Content:
$lessonContent

Requirements:
1. Each question should have exactly 4 choices (options A through D)
2. Include clear and detailed explanations for the correct answer
3. Questions should test understanding, not just memorization
4. Vary question types (conceptual, application, analysis)
5. Ensure questions are factually accurate and educationally sound
6. Avoid ambiguous wording that could confuse students
7. Make distractors (wrong choices) plausible but clearly incorrect

Quality Guidelines (for teacher review):
- Questions should be challenging but fair for the specified difficulty level
- Explanations should help students learn, not just state the answer
- Consider common misconceptions students might have

Return the response in the following JSON format:
{
  "questions": [
    {
      "question": "Question text here",
      "choices": ["Choice A", "Choice B", "Choice C", "Choice D"],
      "correctIndex": 0,
      "explanation": "Detailed explanation of why this answer is correct and why other options are incorrect",
      "difficulty": "$difficulty"
    }
  ]
}

Only return valid JSON, no additional text.
''';

      final content = [Content.text(prompt)];
      final response = await _geminiModel.generateContent(content);
      final responseText = response.text;

      if (responseText == null || responseText.isEmpty) {
        return Left(AIFailure.generationFailed());
      }

      // Parse JSON response
      final jsonStr = _extractJson(responseText);
      final json = jsonDecode(jsonStr) as Map<String, dynamic>;
      final questionsJson = json['questions'] as List<dynamic>;

      final questions = questionsJson.map((q) {
        return QuizQuestionModel(
          id: _uuid.v4(),
          question: q['question'] as String,
          choices: List<String>.from(q['choices'] as List),
          correctIndex: q['correctIndex'] as int,
          explanation: q['explanation'] as String,
          difficulty: QuestionDifficulty.fromString(
            q['difficulty'] as String? ?? difficulty,
          ),
        );
      }).toList();

      return Right(questions);
    } catch (e) {
      return Left(
        AIFailure(message: 'Failed to generate questions: ${e.toString()}'),
      );
    }
  }

  String _extractJson(String text) {
    // Find JSON in the response
    final startIndex = text.indexOf('{');
    final endIndex = text.lastIndexOf('}');
    if (startIndex != -1 && endIndex != -1) {
      return text.substring(startIndex, endIndex + 1);
    }
    return text;
  }

  @override
  Future<Either<Failure, QuizEntity>> createQuiz(QuizEntity quiz) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final currentUser = _auth.currentUser;
      if (currentUser == null) {
        return const Left(AuthFailure(message: 'User not authenticated'));
      }

      // Ensure createdBy is set to current user
      final quizWithUser = quiz is QuizModel 
          ? quiz.copyWith(createdBy: currentUser.uid)
          : QuizModel.fromEntity(quiz).copyWith(createdBy: currentUser.uid);
      
      final model = quizWithUser is QuizModel ? quizWithUser : QuizModel.fromEntity(quizWithUser);
      final docRef = await _quizzesCollection.add(model.toMap());

      return Right(model.copyWith(id: docRef.id));
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, QuizEntity>> updateQuiz(QuizEntity quiz) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final model = QuizModel.fromEntity(
        quiz,
      ).copyWith(updatedAt: DateTime.now());

      await _quizzesCollection.doc(quiz.id).update(model.toMap());

      return Right(model);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> approveQuiz({
    required String quizId,
    required String approverId,
  }) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      await _quizzesCollection.doc(quizId).update({
        'isApproved': true,
        'approvedBy': approverId,
        'approvedAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> rejectQuiz({
    required String quizId,
    required String reason,
  }) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      await _quizzesCollection.doc(quizId).update({
        'rejectionReason': reason,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteQuiz(String id) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      await _quizzesCollection.doc(id).delete();

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, QuizAttemptEntity>> submitQuizAttempt({
    required String quizId,
    required String lessonId,
    required String userId,
    required List<QuizAnswer> answers,
    required int timeSpent,
  }) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final score = answers.where((a) => a.isCorrect).length;
      final now = DateTime.now();

      final attempt = QuizAttemptModel(
        id: '',
        quizId: quizId,
        lessonId: lessonId,
        userId: userId,
        answers: answers
            .map(
              (a) => QuizAnswerModel(
                questionId: a.questionId,
                selectedIndex: a.selectedIndex,
                correctIndex: a.correctIndex,
                isCorrect: a.isCorrect,
                timeSpent: a.timeSpent,
              ),
            )
            .toList(),
        score: score,
        totalQuestions: answers.length,
        timeSpent: timeSpent,
        startedAt: now.subtract(Duration(seconds: timeSpent)),
        completedAt: now,
      );

      final docRef = await _attemptsCollection.add(attempt.toMap());

      // Update quiz statistics
      final quizDoc = await _quizzesCollection.doc(quizId).get();
      if (quizDoc.exists) {
        final data = quizDoc.data() as Map<String, dynamic>;
        final attemptCount = (data['attemptCount'] ?? 0) as int;
        final currentAvg = (data['averageScore'] ?? 0).toDouble();

        final newAvg =
            ((currentAvg * attemptCount) + (score / answers.length * 100)) /
            (attemptCount + 1);

        await _quizzesCollection.doc(quizId).update({
          'attemptCount': FieldValue.increment(1),
          'averageScore': newAvg,
        });
      }

      // Update user progress
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .update({
            'progress.quizzesTaken': FieldValue.increment(1),
            'progress.totalScore': FieldValue.increment(score),
          });

      return Right(
        QuizAttemptModel(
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
        ),
      );
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<QuizAttemptEntity>>> getUserQuizAttempts(
    String userId, {
    String? lessonId,
    int limit = 20,
  }) async {
    try {
      Query query = _attemptsCollection
          .where('userId', isEqualTo: userId)
          .orderBy('completedAt', descending: true);

      if (lessonId != null) {
        query = query.where('lessonId', isEqualTo: lessonId);
      }

      query = query.limit(limit);

      final snapshot = await query.get();
      final attempts = snapshot.docs
          .map((doc) => QuizAttemptModel.fromFirestore(doc))
          .toList();

      return Right(attempts);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, QuizAttemptEntity>> getQuizAttemptById(
    String id,
  ) async {
    try {
      final doc = await _attemptsCollection.doc(id).get();
      if (!doc.exists) {
        return Left(FirestoreFailure.documentNotFound());
      }

      return Right(QuizAttemptModel.fromFirestore(doc));
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getQuizStatistics(
    String quizId,
  ) async {
    try {
      final quizDoc = await _quizzesCollection.doc(quizId).get();
      if (!quizDoc.exists) {
        return Left(FirestoreFailure.documentNotFound());
      }

      final data = quizDoc.data() as Map<String, dynamic>;

      // Get attempts for detailed stats
      final attemptsSnapshot = await _attemptsCollection
          .where('quizId', isEqualTo: quizId)
          .get();

      final attempts = attemptsSnapshot.docs
          .map((doc) => QuizAttemptModel.fromFirestore(doc))
          .toList();

      // Calculate statistics
      final passCount = attempts.where((a) => a.passed).length;
      final avgTimeSpent = attempts.isEmpty
          ? 0
          : attempts.map((a) => a.timeSpent).reduce((a, b) => a + b) ~/
                attempts.length;

      return Right({
        'attemptCount': data['attemptCount'] ?? 0,
        'averageScore': data['averageScore'] ?? 0.0,
        'passRate': attempts.isEmpty
            ? 0.0
            : (passCount / attempts.length) * 100,
        'averageTimeSpent': avgTimeSpent,
        'totalAttempts': attempts.length,
        'passCount': passCount,
        'failCount': attempts.length - passCount,
      });
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  // ============ QUIZ EDITOR METHODS ============

  @override
  Future<Either<Failure, QuizEntity>> updateQuestion({
    required String quizId,
    required int questionIndex,
    required QuizQuestion updatedQuestion,
    required String editorId,
  }) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final quizResult = await getQuizById(quizId);
      return quizResult.fold((failure) => Left(failure), (quiz) {
        final questions = List<QuizQuestion>.from(quiz.questions);
        if (questionIndex < 0 || questionIndex >= questions.length) {
          return Left(
            FirestoreFailure(message: 'Question index out of bounds'),
          );
        }

        questions[questionIndex] = updatedQuestion;
        final updated = quiz.copyWith(
          questions: questions,
          lastEditedBy: editorId,
          lastEditedAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        return updateQuiz(updated);
      });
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
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final quizResult = await getQuizById(quizId);
      return quizResult.fold((failure) => Left(failure), (quiz) {
        final questions = List<QuizQuestion>.from(quiz.questions);
        // Set order index for new question
        final questionWithOrder = newQuestion.copyWith(
          orderIndex: questions.length,
        );
        questions.add(questionWithOrder);

        final updated = quiz.copyWith(
          questions: questions,
          lastEditedBy: editorId,
          lastEditedAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        return updateQuiz(updated);
      });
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
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final quizResult = await getQuizById(quizId);
      return quizResult.fold((failure) => Left(failure), (quiz) {
        final questions = List<QuizQuestion>.from(quiz.questions);
        if (questionIndex < 0 || questionIndex >= questions.length) {
          return Left(
            FirestoreFailure(message: 'Question index out of bounds'),
          );
        }
        questions.removeAt(questionIndex);

        // Reindex remaining questions
        for (int i = 0; i < questions.length; i++) {
          questions[i] = questions[i].copyWith(orderIndex: i);
        }

        final updated = quiz.copyWith(
          questions: questions,
          lastEditedBy: editorId,
          lastEditedAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        return updateQuiz(updated);
      });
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
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final quizResult = await getQuizById(quizId);
      return quizResult.fold((failure) => Left(failure), (quiz) {
        final reorderedQuestions = <QuizQuestion>[];

        for (int i = 0; i < newOrder.length; i++) {
          final oldIndex = newOrder[i];
          if (oldIndex >= 0 && oldIndex < quiz.questions.length) {
            reorderedQuestions.add(
              quiz.questions[oldIndex].copyWith(orderIndex: i),
            );
          }
        }

        final updated = quiz.copyWith(
          questions: reorderedQuestions,
          lastEditedBy: editorId,
          lastEditedAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        return updateQuiz(updated);
      });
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
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final quizResult = await getQuizById(quizId);
      return quizResult.fold((failure) => Left(failure), (quiz) {
        if (quiz.status != QuizStatus.draft) {
          return Left(
            FirestoreFailure(
              message: 'Only draft quizzes can be submitted for review',
            ),
          );
        }

        final updated = quiz.copyWith(
          status: QuizStatus.review,
          lastEditedBy: submitterId,
          lastEditedAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        return updateQuiz(updated);
      });
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, QuizEntity>> publishQuiz({
    required String quizId,
    required String approverId,
  }) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final quizResult = await getQuizById(quizId);
      return quizResult.fold((failure) => Left(failure), (quiz) {
        final updated = quiz.copyWith(
          status: QuizStatus.published,
          isApproved: true,
          approvedBy: approverId,
          approvedAt: DateTime.now(),
          lastEditedBy: approverId,
          lastEditedAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        return updateQuiz(updated);
      });
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, QuizEntity>> unpublishQuiz({
    required String quizId,
    required String editorId,
  }) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final quizResult = await getQuizById(quizId);
      return quizResult.fold((failure) => Left(failure), (quiz) {
        final updated = quiz.copyWith(
          status: QuizStatus.draft,
          isApproved: false,
          lastEditedBy: editorId,
          lastEditedAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        return updateQuiz(updated);
      });
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, QuizEntity>> archiveQuiz({
    required String quizId,
    required String editorId,
  }) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final quizResult = await getQuizById(quizId);
      return quizResult.fold((failure) => Left(failure), (quiz) {
        final updated = quiz.copyWith(
          status: QuizStatus.archived,
          lastEditedBy: editorId,
          lastEditedAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        return updateQuiz(updated);
      });
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, QuizEntity>> duplicateQuiz({
    required String quizId,
    required String creatorId,
  }) async {
    try {
      if (!await _networkInfo.isConnected) {
        return const Left(NetworkFailure());
      }

      final quizResult = await getQuizById(quizId);
      return quizResult.fold((failure) => Left(failure), (quiz) {
        final now = DateTime.now();
        // Create new questions with new IDs
        final newQuestions = quiz.questions.map((q) {
          return q.copyWith(id: _uuid.v4());
        }).toList();

        final duplicatedQuiz = QuizModel(
          id: '',
          lessonId: quiz.lessonId,
          title: '${quiz.title} (Copy)',
          description: quiz.description,
          questions: newQuestions,
          timePerQuestion: quiz.timePerQuestion,
          status: QuizStatus.draft,
          isApproved: false,
          createdBy: creatorId,
          createdByAI: false, // Duplicated by human
          lastEditedBy: creatorId,
          lastEditedAt: now,
          createdAt: now,
          updatedAt: now,
        );

        return createQuiz(duplicatedQuiz);
      });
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
    try {
      Query query = _quizzesCollection
          .where('status', isEqualTo: status.value)
          .orderBy('updatedAt', descending: true);

      if (lastDocumentId != null) {
        final lastDoc = await _quizzesCollection.doc(lastDocumentId).get();
        if (lastDoc.exists) {
          query = query.startAfterDocument(lastDoc);
        }
      }

      query = query.limit(limit);

      final snapshot = await query.get();
      final quizzes = snapshot.docs
          .map((doc) => QuizModel.fromFirestore(doc))
          .toList();

      return Right(quizzes);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<QuizEntity>>> getDraftQuizzes({
    String? createdBy,
    int limit = 20,
  }) async {
    try {
      Query query = _quizzesCollection.where(
        'status',
        isEqualTo: QuizStatus.draft.value,
      );

      if (createdBy != null) {
        query = query.where('createdBy', isEqualTo: createdBy);
      }

      query = query.orderBy('updatedAt', descending: true).limit(limit);

      final snapshot = await query.get();
      final quizzes = snapshot.docs
          .map((doc) => QuizModel.fromFirestore(doc))
          .toList();

      return Right(quizzes);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<QuizEntity>>> getReviewQuizzes({
    int limit = 20,
  }) async {
    try {
      final snapshot = await _quizzesCollection
          .where('status', isEqualTo: QuizStatus.review.value)
          .orderBy('updatedAt', descending: true)
          .limit(limit)
          .get();

      final quizzes = snapshot.docs
          .map((doc) => QuizModel.fromFirestore(doc))
          .toList();

      return Right(quizzes);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<QuizEntity>>> getPublishedQuizzes({
    String? lessonId,
    int limit = 20,
    String? lastDocumentId,
  }) async {
    try {
      Query query = _quizzesCollection.where(
        'status',
        isEqualTo: QuizStatus.published.value,
      );

      if (lessonId != null) {
        query = query.where('lessonId', isEqualTo: lessonId);
      }

      query = query.orderBy('updatedAt', descending: true);

      if (lastDocumentId != null) {
        final lastDoc = await _quizzesCollection.doc(lastDocumentId).get();
        if (lastDoc.exists) {
          query = query.startAfterDocument(lastDoc);
        }
      }

      query = query.limit(limit);

      final snapshot = await query.get();
      final quizzes = snapshot.docs
          .map((doc) => QuizModel.fromFirestore(doc))
          .toList();

      return Right(quizzes);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<QuizEntity>>> getQuizzesByAuthor(
    String authorId, {
    QuizStatus? status,
    int limit = 20,
  }) async {
    try {
      Query query = _quizzesCollection.where('createdBy', isEqualTo: authorId);

      if (status != null) {
        query = query.where('status', isEqualTo: status.value);
      }

      query = query.orderBy('updatedAt', descending: true).limit(limit);

      final snapshot = await query.get();
      final quizzes = snapshot.docs
          .map((doc) => QuizModel.fromFirestore(doc))
          .toList();

      return Right(quizzes);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Database error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  // ============ OFFLINE SYNC METHODS ============

  @override
  Future<Either<Failure, void>> cacheQuizLocally(QuizEntity quiz) async {
    try {
      // Use Firestore's offline persistence
      // Data is automatically cached when using Firestore
      // This method can be extended with custom local storage if needed
      final model = QuizModel.fromEntity(quiz);
      await _quizzesCollection
          .doc(quiz.id)
          .set(model.toMap(), SetOptions(merge: true));
      return const Right(null);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<QuizEntity>>> getCachedQuizzes() async {
    try {
      // Get from cache using Firestore's offline capabilities
      final snapshot = await _quizzesCollection.get(
        const GetOptions(source: Source.cache),
      );

      final quizzes = snapshot.docs
          .map((doc) => QuizModel.fromFirestore(doc))
          .toList();

      return Right(quizzes);
    } on FirebaseException catch (e) {
      return Left(FirestoreFailure(message: e.message ?? 'Cache error'));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<QuizEntity>>> syncLocalChanges() async {
    try {
      // Firestore handles sync automatically when online
      // Wait for pending writes to complete
      await _firestore.waitForPendingWrites();

      // Return the synced quizzes from server
      final snapshot = await _quizzesCollection
          .orderBy('updatedAt', descending: true)
          .limit(50)
          .get();

      final quizzes = snapshot.docs
          .map((doc) => QuizModel.fromFirestore(doc))
          .toList();

      return Right(quizzes);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> hasPendingChanges() async {
    try {
      // Check if there are pending writes
      // This is a simplified check - in production, you might want
      // to track pending changes more explicitly
      // For now, always return false (no pending changes)
      return const Right(false);
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }
}
