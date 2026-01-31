import 'package:equatable/equatable.dart';
import '../../../domain/entities/quiz_entity.dart';

/// Quiz Editor events - Admin/Teacher only
abstract class QuizEditorEvent extends Equatable {
  const QuizEditorEvent();

  @override
  List<Object?> get props => [];
}

/// Load quiz for editing
class QuizEditorLoadRequested extends QuizEditorEvent {
  final String quizId;

  const QuizEditorLoadRequested({required this.quizId});

  @override
  List<Object?> get props => [quizId];
}

/// Generate new quiz from lesson using AI
class QuizEditorGenerateFromLesson extends QuizEditorEvent {
  final String lessonId;
  final String lessonTitle;
  final String lessonContent;
  final int questionCount;
  final String difficulty;

  const QuizEditorGenerateFromLesson({
    required this.lessonId,
    required this.lessonTitle,
    required this.lessonContent,
    this.questionCount = 5,
    this.difficulty = 'medium',
  });

  @override
  List<Object?> get props => [
    lessonId,
    lessonTitle,
    lessonContent,
    questionCount,
    difficulty,
  ];
}

/// Update quiz title
class QuizEditorTitleUpdated extends QuizEditorEvent {
  final String title;

  const QuizEditorTitleUpdated({required this.title});

  @override
  List<Object?> get props => [title];
}

/// Update quiz description
class QuizEditorDescriptionUpdated extends QuizEditorEvent {
  final String description;

  const QuizEditorDescriptionUpdated({required this.description});

  @override
  List<Object?> get props => [description];
}

/// Update time per question
class QuizEditorTimePerQuestionUpdated extends QuizEditorEvent {
  final int seconds;

  const QuizEditorTimePerQuestionUpdated({required this.seconds});

  @override
  List<Object?> get props => [seconds];
}

/// Edit a specific question
class QuizEditorQuestionUpdated extends QuizEditorEvent {
  final int questionIndex;
  final QuizQuestion updatedQuestion;

  const QuizEditorQuestionUpdated({
    required this.questionIndex,
    required this.updatedQuestion,
  });

  @override
  List<Object?> get props => [questionIndex, updatedQuestion];
}

/// Update question text
class QuizEditorQuestionTextUpdated extends QuizEditorEvent {
  final int questionIndex;
  final String questionText;

  const QuizEditorQuestionTextUpdated({
    required this.questionIndex,
    required this.questionText,
  });

  @override
  List<Object?> get props => [questionIndex, questionText];
}

/// Update an option/choice
class QuizEditorOptionUpdated extends QuizEditorEvent {
  final int questionIndex;
  final int optionIndex;
  final String optionText;

  const QuizEditorOptionUpdated({
    required this.questionIndex,
    required this.optionIndex,
    required this.optionText,
  });

  @override
  List<Object?> get props => [questionIndex, optionIndex, optionText];
}

/// Update correct answer index
class QuizEditorCorrectAnswerUpdated extends QuizEditorEvent {
  final int questionIndex;
  final int correctIndex;

  const QuizEditorCorrectAnswerUpdated({
    required this.questionIndex,
    required this.correctIndex,
  });

  @override
  List<Object?> get props => [questionIndex, correctIndex];
}

/// Update question explanation
class QuizEditorExplanationUpdated extends QuizEditorEvent {
  final int questionIndex;
  final String explanation;

  const QuizEditorExplanationUpdated({
    required this.questionIndex,
    required this.explanation,
  });

  @override
  List<Object?> get props => [questionIndex, explanation];
}

/// Add a new question
class QuizEditorQuestionAdded extends QuizEditorEvent {
  final QuizQuestion? question; // Optional - use default if null

  const QuizEditorQuestionAdded({this.question});

  @override
  List<Object?> get props => [question];
}

/// Delete a question
class QuizEditorQuestionDeleted extends QuizEditorEvent {
  final int questionIndex;

  const QuizEditorQuestionDeleted({required this.questionIndex});

  @override
  List<Object?> get props => [questionIndex];
}

/// Reorder questions
class QuizEditorQuestionsReordered extends QuizEditorEvent {
  final int oldIndex;
  final int newIndex;

  const QuizEditorQuestionsReordered({
    required this.oldIndex,
    required this.newIndex,
  });

  @override
  List<Object?> get props => [oldIndex, newIndex];
}

/// Save quiz as draft
class QuizEditorSaveAsDraft extends QuizEditorEvent {
  const QuizEditorSaveAsDraft();
}

/// Submit quiz for review
class QuizEditorSubmitForReview extends QuizEditorEvent {
  const QuizEditorSubmitForReview();
}

/// Publish quiz (admin/teacher approval)
class QuizEditorPublish extends QuizEditorEvent {
  const QuizEditorPublish();
}

/// Unpublish quiz (back to draft)
class QuizEditorUnpublish extends QuizEditorEvent {
  const QuizEditorUnpublish();
}

/// Archive quiz
class QuizEditorArchive extends QuizEditorEvent {
  const QuizEditorArchive();
}

/// Delete quiz permanently
class QuizEditorDelete extends QuizEditorEvent {
  const QuizEditorDelete();
}

/// Duplicate quiz
class QuizEditorDuplicate extends QuizEditorEvent {
  const QuizEditorDuplicate();
}

/// Preview quiz as student
class QuizEditorPreviewToggled extends QuizEditorEvent {
  final bool isPreviewMode;

  const QuizEditorPreviewToggled({required this.isPreviewMode});

  @override
  List<Object?> get props => [isPreviewMode];
}

/// Validate quiz before publishing
class QuizEditorValidationRequested extends QuizEditorEvent {
  const QuizEditorValidationRequested();
}

/// Discard all changes
class QuizEditorDiscardChanges extends QuizEditorEvent {
  const QuizEditorDiscardChanges();
}

/// Reset editor state
class QuizEditorReset extends QuizEditorEvent {
  const QuizEditorReset();
}
