import 'package:equatable/equatable.dart';
import '../../domain/entities/quiz_entity.dart';

/// Quiz events
abstract class QuizEvent extends Equatable {
  const QuizEvent();

  @override
  List<Object?> get props => [];
}

/// Load quiz by ID
class QuizLoadRequested extends QuizEvent {
  final String quizId;

  const QuizLoadRequested({required this.quizId});

  @override
  List<Object?> get props => [quizId];
}

/// Load quizzes for a lesson
class QuizForLessonLoadRequested extends QuizEvent {
  final String lessonId;

  const QuizForLessonLoadRequested({required this.lessonId});

  @override
  List<Object?> get props => [lessonId];
}

/// Generate quiz using AI
class QuizGenerateRequested extends QuizEvent {
  final String lessonId;
  final String lessonContent;
  final int questionCount;
  final String difficulty;

  const QuizGenerateRequested({
    required this.lessonId,
    required this.lessonContent,
    this.questionCount = 5,
    this.difficulty = 'medium',
  });

  @override
  List<Object?> get props => [
    lessonId,
    lessonContent,
    questionCount,
    difficulty,
  ];
}

/// Start quiz
class QuizStarted extends QuizEvent {
  final String quizId;

  const QuizStarted({required this.quizId});

  @override
  List<Object?> get props => [quizId];
}

/// Answer question
class QuizQuestionAnswered extends QuizEvent {
  final int questionIndex;
  final int selectedIndex;

  const QuizQuestionAnswered({
    required this.questionIndex,
    required this.selectedIndex,
  });

  @override
  List<Object?> get props => [questionIndex, selectedIndex];
}

/// Move to next question
class QuizNextQuestion extends QuizEvent {
  const QuizNextQuestion();
}

/// Move to previous question
class QuizPreviousQuestion extends QuizEvent {
  const QuizPreviousQuestion();
}

/// Submit quiz
class QuizSubmitted extends QuizEvent {
  const QuizSubmitted();
}

/// Timer tick
class QuizTimerTick extends QuizEvent {
  final int remainingSeconds;

  const QuizTimerTick({required this.remainingSeconds});

  @override
  List<Object?> get props => [remainingSeconds];
}

/// Load all available quizzes
class QuizListLoadRequested extends QuizEvent {
  const QuizListLoadRequested();
}

/// Load pending quizzes (for teachers)
class QuizPendingLoadRequested extends QuizEvent {
  const QuizPendingLoadRequested();
}

/// Approve quiz
class QuizApproved extends QuizEvent {
  final String quizId;

  const QuizApproved({required this.quizId});

  @override
  List<Object?> get props => [quizId];
}

/// Reject quiz
class QuizRejected extends QuizEvent {
  final String quizId;
  final String reason;

  const QuizRejected({required this.quizId, required this.reason});

  @override
  List<Object?> get props => [quizId, reason];
}

/// Create quiz
class QuizCreateRequested extends QuizEvent {
  final QuizEntity quiz;

  const QuizCreateRequested({required this.quiz});

  @override
  List<Object?> get props => [quiz];
}

/// Load user's quiz history
class QuizHistoryLoadRequested extends QuizEvent {
  final String userId;
  final String? lessonId;

  const QuizHistoryLoadRequested({required this.userId, this.lessonId});

  @override
  List<Object?> get props => [userId, lessonId];
}
