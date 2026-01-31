import 'package:equatable/equatable.dart';
import '../../domain/entities/quiz_entity.dart';

/// Quiz states
abstract class QuizState extends Equatable {
  const QuizState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class QuizInitial extends QuizState {
  const QuizInitial();
}

/// Loading state
class QuizLoading extends QuizState {
  const QuizLoading();
}

/// Quiz loaded
class QuizLoaded extends QuizState {
  final QuizEntity quiz;

  const QuizLoaded({required this.quiz});

  @override
  List<Object?> get props => [quiz];
}

/// Quizzes for lesson loaded
class QuizzesForLessonLoaded extends QuizState {
  final List<QuizEntity> quizzes;
  final String lessonId;

  const QuizzesForLessonLoaded({required this.quizzes, required this.lessonId});

  @override
  List<Object?> get props => [quizzes, lessonId];
}

/// All available quizzes loaded
class QuizListLoaded extends QuizState {
  final List<QuizEntity> quizzes;

  const QuizListLoaded({required this.quizzes});

  @override
  List<Object?> get props => [quizzes];
}

/// Quiz in progress
class QuizInProgress extends QuizState {
  final QuizEntity quiz;
  final int currentQuestionIndex;
  final Map<int, int> answers; // questionIndex -> selectedIndex
  final int remainingSeconds;
  final int totalTimeSpent;

  const QuizInProgress({
    required this.quiz,
    required this.currentQuestionIndex,
    required this.answers,
    required this.remainingSeconds,
    this.totalTimeSpent = 0,
  });

  @override
  List<Object?> get props => [
    quiz,
    currentQuestionIndex,
    answers,
    remainingSeconds,
    totalTimeSpent,
  ];

  QuizInProgress copyWith({
    QuizEntity? quiz,
    int? currentQuestionIndex,
    Map<int, int>? answers,
    int? remainingSeconds,
    int? totalTimeSpent,
  }) {
    return QuizInProgress(
      quiz: quiz ?? this.quiz,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      answers: answers ?? this.answers,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      totalTimeSpent: totalTimeSpent ?? this.totalTimeSpent,
    );
  }

  /// Current question
  QuizQuestion get currentQuestion => quiz.questions[currentQuestionIndex];

  /// Check if current question is answered
  bool get isCurrentAnswered => answers.containsKey(currentQuestionIndex);

  /// Check if all questions are answered
  bool get allAnswered => answers.length == quiz.questions.length;

  /// Check if on first question
  bool get isFirstQuestion => currentQuestionIndex == 0;

  /// Check if on last question
  bool get isLastQuestion => currentQuestionIndex == quiz.questions.length - 1;

  /// Get progress percentage
  double get progress => (currentQuestionIndex + 1) / quiz.questions.length;

  /// Get answered count
  int get answeredCount => answers.length;

  /// Get current answer if exists
  int? get currentAnswer => answers[currentQuestionIndex];

  /// Check if time is running low (less than 30 seconds)
  bool get isTimeWarning => remainingSeconds < 30;

  /// Format remaining time
  String get formattedTimeRemaining {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}

/// Quiz generating
class QuizGenerating extends QuizState {
  const QuizGenerating();
}

/// Quiz questions generated
class QuizQuestionsGenerated extends QuizState {
  final List<QuizQuestion> questions;
  final String lessonId;

  const QuizQuestionsGenerated({
    required this.questions,
    required this.lessonId,
  });

  @override
  List<Object?> get props => [questions, lessonId];
}

/// Quiz completed
class QuizCompleted extends QuizState {
  final QuizAttemptEntity attempt;
  final QuizEntity quiz;

  const QuizCompleted({required this.attempt, required this.quiz});

  @override
  List<Object?> get props => [attempt, quiz];

  /// Get percentage score
  double get percentage => attempt.percentage;

  /// Check if passed
  bool get passed => attempt.passed;

  /// Get correct count
  int get correctCount => attempt.correctCount;

  /// Get incorrect count
  int get incorrectCount => attempt.incorrectCount;
}

/// Quiz history loaded
class QuizHistoryLoaded extends QuizState {
  final List<QuizAttemptEntity> attempts;

  const QuizHistoryLoaded({required this.attempts});

  @override
  List<Object?> get props => [attempts];
}

/// Pending quizzes loaded (for teachers)
class QuizPendingLoaded extends QuizState {
  final List<QuizEntity> quizzes;

  const QuizPendingLoaded({required this.quizzes});

  @override
  List<Object?> get props => [quizzes];
}

/// Quiz created
class QuizCreated extends QuizState {
  final QuizEntity quiz;

  const QuizCreated({required this.quiz});

  @override
  List<Object?> get props => [quiz];
}

/// Quiz approved
class QuizApproveSuccess extends QuizState {
  final String quizId;

  const QuizApproveSuccess({required this.quizId});

  @override
  List<Object?> get props => [quizId];
}

/// Quiz error
class QuizError extends QuizState {
  final String message;

  const QuizError({required this.message});

  @override
  List<Object?> get props => [message];
}
