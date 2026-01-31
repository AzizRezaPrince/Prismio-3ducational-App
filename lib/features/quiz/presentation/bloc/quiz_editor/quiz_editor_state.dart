import 'package:equatable/equatable.dart';
import '../../../domain/entities/quiz_entity.dart';

/// Quiz Editor states - Admin/Teacher only
abstract class QuizEditorState extends Equatable {
  const QuizEditorState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class QuizEditorInitial extends QuizEditorState {
  const QuizEditorInitial();
}

/// Loading quiz for editing
class QuizEditorLoading extends QuizEditorState {
  final String? message;

  const QuizEditorLoading({this.message});

  @override
  List<Object?> get props => [message];
}

/// Generating quiz with AI
class QuizEditorGenerating extends QuizEditorState {
  final String lessonId;
  final String message;

  const QuizEditorGenerating({
    required this.lessonId,
    this.message = 'Generating quiz with AI...',
  });

  @override
  List<Object?> get props => [lessonId, message];
}

/// Quiz loaded and ready for editing
class QuizEditorLoaded extends QuizEditorState {
  final QuizEntity quiz;
  final QuizEntity? originalQuiz; // For tracking changes
  final bool hasUnsavedChanges;
  final bool isPreviewMode;
  final List<QuizValidationError> validationErrors;
  final int? selectedQuestionIndex;

  const QuizEditorLoaded({
    required this.quiz,
    this.originalQuiz,
    this.hasUnsavedChanges = false,
    this.isPreviewMode = false,
    this.validationErrors = const [],
    this.selectedQuestionIndex,
  });

  /// Check if quiz is valid for publishing
  bool get isValidForPublishing => validationErrors.isEmpty;

  /// Check if quiz has minimum required questions
  bool get hasMinimumQuestions => quiz.questions.length >= 1;

  /// Get current status display name
  String get statusDisplayName => quiz.status.displayName;

  QuizEditorLoaded copyWith({
    QuizEntity? quiz,
    QuizEntity? originalQuiz,
    bool? hasUnsavedChanges,
    bool? isPreviewMode,
    List<QuizValidationError>? validationErrors,
    int? selectedQuestionIndex,
  }) {
    return QuizEditorLoaded(
      quiz: quiz ?? this.quiz,
      originalQuiz: originalQuiz ?? this.originalQuiz,
      hasUnsavedChanges: hasUnsavedChanges ?? this.hasUnsavedChanges,
      isPreviewMode: isPreviewMode ?? this.isPreviewMode,
      validationErrors: validationErrors ?? this.validationErrors,
      selectedQuestionIndex:
          selectedQuestionIndex ?? this.selectedQuestionIndex,
    );
  }

  @override
  List<Object?> get props => [
    quiz,
    originalQuiz,
    hasUnsavedChanges,
    isPreviewMode,
    validationErrors,
    selectedQuestionIndex,
  ];
}

/// Saving quiz
class QuizEditorSaving extends QuizEditorState {
  final QuizEntity quiz;
  final String message;

  const QuizEditorSaving({required this.quiz, this.message = 'Saving...'});

  @override
  List<Object?> get props => [quiz, message];
}

/// Quiz saved successfully
class QuizEditorSaved extends QuizEditorState {
  final QuizEntity quiz;
  final String message;

  const QuizEditorSaved({
    required this.quiz,
    this.message = 'Saved successfully',
  });

  @override
  List<Object?> get props => [quiz, message];
}

/// Quiz published successfully
class QuizEditorPublished extends QuizEditorState {
  final QuizEntity quiz;

  const QuizEditorPublished({required this.quiz});

  @override
  List<Object?> get props => [quiz];
}

/// Quiz deleted
class QuizEditorDeleted extends QuizEditorState {
  final String quizId;

  const QuizEditorDeleted({required this.quizId});

  @override
  List<Object?> get props => [quizId];
}

/// Quiz duplicated
class QuizEditorDuplicated extends QuizEditorState {
  final QuizEntity newQuiz;

  const QuizEditorDuplicated({required this.newQuiz});

  @override
  List<Object?> get props => [newQuiz];
}

/// Error state
class QuizEditorError extends QuizEditorState {
  final String message;
  final QuizEntity? quiz; // Keep quiz data if available

  const QuizEditorError({required this.message, this.quiz});

  @override
  List<Object?> get props => [message, quiz];
}

/// Validation error for quiz questions
class QuizValidationError extends Equatable {
  final int? questionIndex;
  final String field;
  final String message;
  final QuizValidationErrorType type;

  const QuizValidationError({
    this.questionIndex,
    required this.field,
    required this.message,
    required this.type,
  });

  /// Check if this is a question-level error
  bool get isQuestionError => questionIndex != null;

  /// Check if this is a quiz-level error
  bool get isQuizError => questionIndex == null;

  @override
  List<Object?> get props => [questionIndex, field, message, type];
}

/// Types of validation errors
enum QuizValidationErrorType {
  emptyTitle,
  emptyQuestion,
  emptyOption,
  duplicateOptions,
  noCorrectAnswer,
  invalidCorrectIndex,
  emptyExplanation,
  tooFewQuestions,
  tooFewOptions,
}
