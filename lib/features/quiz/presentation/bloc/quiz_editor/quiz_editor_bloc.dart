import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../../domain/entities/quiz_entity.dart';
import '../../../domain/repositories/quiz_repository.dart';
import 'quiz_editor_event.dart';
import 'quiz_editor_state.dart';

/// Quiz Editor BLoC for Admin/Teacher quiz editing
///
/// This BLoC handles all quiz editing operations including:
/// - Loading and editing existing quizzes
/// - AI-generated quiz creation
/// - Question CRUD operations
/// - Publishing workflow (DRAFT -> REVIEW -> PUBLISHED)
/// - Validation before publishing
class QuizEditorBloc extends Bloc<QuizEditorEvent, QuizEditorState> {
  final QuizRepository _quizRepository;
  final String _userId;
  final bool _isAdmin;
  final bool _isTeacher;

  final Uuid _uuid = const Uuid();

  QuizEditorBloc({
    required QuizRepository quizRepository,
    required String userId,
    bool isAdmin = false,
    bool isTeacher = false,
  }) : _quizRepository = quizRepository,
       _userId = userId,
       _isAdmin = isAdmin,
       _isTeacher = isTeacher,
       super(const QuizEditorInitial()) {
    // Load and navigation
    on<QuizEditorLoadRequested>(_onLoadRequested);
    on<QuizEditorGenerateFromLesson>(_onGenerateFromLesson);
    on<QuizEditorReset>(_onReset);

    // Quiz-level edits
    on<QuizEditorTitleUpdated>(_onTitleUpdated);
    on<QuizEditorDescriptionUpdated>(_onDescriptionUpdated);
    on<QuizEditorTimePerQuestionUpdated>(_onTimePerQuestionUpdated);

    // Question edits
    on<QuizEditorQuestionUpdated>(_onQuestionUpdated);
    on<QuizEditorQuestionTextUpdated>(_onQuestionTextUpdated);
    on<QuizEditorOptionUpdated>(_onOptionUpdated);
    on<QuizEditorCorrectAnswerUpdated>(_onCorrectAnswerUpdated);
    on<QuizEditorExplanationUpdated>(_onExplanationUpdated);

    // Question CRUD
    on<QuizEditorQuestionAdded>(_onQuestionAdded);
    on<QuizEditorQuestionDeleted>(_onQuestionDeleted);
    on<QuizEditorQuestionsReordered>(_onQuestionsReordered);

    // Save and publish
    on<QuizEditorSaveAsDraft>(_onSaveAsDraft);
    on<QuizEditorSubmitForReview>(_onSubmitForReview);
    on<QuizEditorPublish>(_onPublish);
    on<QuizEditorUnpublish>(_onUnpublish);
    on<QuizEditorArchive>(_onArchive);
    on<QuizEditorDelete>(_onDelete);
    on<QuizEditorDuplicate>(_onDuplicate);

    // Preview and validation
    on<QuizEditorPreviewToggled>(_onPreviewToggled);
    on<QuizEditorValidationRequested>(_onValidationRequested);
    on<QuizEditorDiscardChanges>(_onDiscardChanges);
  }

  /// Check if user can edit quizzes
  bool get canEdit => _isAdmin || _isTeacher;

  /// Check if user can publish quizzes
  bool get canPublish => _isAdmin || _isTeacher;

  // ============ LOAD AND NAVIGATION ============

  Future<void> _onLoadRequested(
    QuizEditorLoadRequested event,
    Emitter<QuizEditorState> emit,
  ) async {
    emit(const QuizEditorLoading(message: 'Loading quiz...'));

    final result = await _quizRepository.getQuizById(event.quizId);

    result.fold(
      (failure) => emit(QuizEditorError(message: failure.message)),
      (quiz) => emit(
        QuizEditorLoaded(
          quiz: quiz,
          originalQuiz: quiz,
          hasUnsavedChanges: false,
        ),
      ),
    );
  }

  Future<void> _onGenerateFromLesson(
    QuizEditorGenerateFromLesson event,
    Emitter<QuizEditorState> emit,
  ) async {
    emit(
      QuizEditorGenerating(
        lessonId: event.lessonId,
        message: 'Generating ${event.questionCount} questions with AI...',
      ),
    );

    final result = await _quizRepository.generateQuizQuestions(
      lessonId: event.lessonId,
      lessonContent: event.lessonContent,
      questionCount: event.questionCount,
      difficulty: event.difficulty,
    );

    result.fold((failure) => emit(QuizEditorError(message: failure.message)), (
      questions,
    ) {
      // Create a new draft quiz with generated questions
      final newQuiz = QuizEntity(
        id: _uuid.v4(),
        lessonId: event.lessonId,
        title: '${event.lessonTitle} Quiz',
        description: 'AI-generated quiz for ${event.lessonTitle}',
        questions: questions,
        status: QuizStatus.draft, // AI always creates DRAFT
        createdBy: _userId,
        createdByAI: true,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      emit(
        QuizEditorLoaded(
          quiz: newQuiz,
          originalQuiz: null, // New quiz, no original
          hasUnsavedChanges: true,
        ),
      );
    });
  }

  void _onReset(QuizEditorReset event, Emitter<QuizEditorState> emit) {
    emit(const QuizEditorInitial());
  }

  // ============ QUIZ-LEVEL EDITS ============

  void _onTitleUpdated(
    QuizEditorTitleUpdated event,
    Emitter<QuizEditorState> emit,
  ) {
    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      final updatedQuiz = currentState.quiz.copyWith(
        title: event.title,
        updatedAt: DateTime.now(),
        lastEditedBy: _userId,
        lastEditedAt: DateTime.now(),
      );
      emit(currentState.copyWith(quiz: updatedQuiz, hasUnsavedChanges: true));
    }
  }

  void _onDescriptionUpdated(
    QuizEditorDescriptionUpdated event,
    Emitter<QuizEditorState> emit,
  ) {
    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      final updatedQuiz = currentState.quiz.copyWith(
        description: event.description,
        updatedAt: DateTime.now(),
        lastEditedBy: _userId,
        lastEditedAt: DateTime.now(),
      );
      emit(currentState.copyWith(quiz: updatedQuiz, hasUnsavedChanges: true));
    }
  }

  void _onTimePerQuestionUpdated(
    QuizEditorTimePerQuestionUpdated event,
    Emitter<QuizEditorState> emit,
  ) {
    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      final updatedQuiz = currentState.quiz.copyWith(
        timePerQuestion: event.seconds,
        updatedAt: DateTime.now(),
        lastEditedBy: _userId,
        lastEditedAt: DateTime.now(),
      );
      emit(currentState.copyWith(quiz: updatedQuiz, hasUnsavedChanges: true));
    }
  }

  // ============ QUESTION EDITS ============

  void _onQuestionUpdated(
    QuizEditorQuestionUpdated event,
    Emitter<QuizEditorState> emit,
  ) {
    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      final questions = List<QuizQuestion>.from(currentState.quiz.questions);
      if (event.questionIndex >= 0 && event.questionIndex < questions.length) {
        questions[event.questionIndex] = event.updatedQuestion;

        final updatedQuiz = currentState.quiz.copyWith(
          questions: questions,
          updatedAt: DateTime.now(),
          lastEditedBy: _userId,
          lastEditedAt: DateTime.now(),
        );
        emit(currentState.copyWith(quiz: updatedQuiz, hasUnsavedChanges: true));
      }
    }
  }

  void _onQuestionTextUpdated(
    QuizEditorQuestionTextUpdated event,
    Emitter<QuizEditorState> emit,
  ) {
    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      final questions = List<QuizQuestion>.from(currentState.quiz.questions);
      if (event.questionIndex >= 0 && event.questionIndex < questions.length) {
        questions[event.questionIndex] = questions[event.questionIndex]
            .copyWith(question: event.questionText);

        final updatedQuiz = currentState.quiz.copyWith(
          questions: questions,
          updatedAt: DateTime.now(),
          lastEditedBy: _userId,
          lastEditedAt: DateTime.now(),
        );
        emit(currentState.copyWith(quiz: updatedQuiz, hasUnsavedChanges: true));
      }
    }
  }

  void _onOptionUpdated(
    QuizEditorOptionUpdated event,
    Emitter<QuizEditorState> emit,
  ) {
    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      final questions = List<QuizQuestion>.from(currentState.quiz.questions);
      if (event.questionIndex >= 0 && event.questionIndex < questions.length) {
        final question = questions[event.questionIndex];
        if (event.optionIndex >= 0 &&
            event.optionIndex < question.choices.length) {
          final newChoices = List<String>.from(question.choices);
          newChoices[event.optionIndex] = event.optionText;

          questions[event.questionIndex] = question.copyWith(
            choices: newChoices,
          );

          final updatedQuiz = currentState.quiz.copyWith(
            questions: questions,
            updatedAt: DateTime.now(),
            lastEditedBy: _userId,
            lastEditedAt: DateTime.now(),
          );
          emit(
            currentState.copyWith(quiz: updatedQuiz, hasUnsavedChanges: true),
          );
        }
      }
    }
  }

  void _onCorrectAnswerUpdated(
    QuizEditorCorrectAnswerUpdated event,
    Emitter<QuizEditorState> emit,
  ) {
    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      final questions = List<QuizQuestion>.from(currentState.quiz.questions);
      if (event.questionIndex >= 0 && event.questionIndex < questions.length) {
        questions[event.questionIndex] = questions[event.questionIndex]
            .copyWith(correctIndex: event.correctIndex);

        final updatedQuiz = currentState.quiz.copyWith(
          questions: questions,
          updatedAt: DateTime.now(),
          lastEditedBy: _userId,
          lastEditedAt: DateTime.now(),
        );
        emit(currentState.copyWith(quiz: updatedQuiz, hasUnsavedChanges: true));
      }
    }
  }

  void _onExplanationUpdated(
    QuizEditorExplanationUpdated event,
    Emitter<QuizEditorState> emit,
  ) {
    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      final questions = List<QuizQuestion>.from(currentState.quiz.questions);
      if (event.questionIndex >= 0 && event.questionIndex < questions.length) {
        questions[event.questionIndex] = questions[event.questionIndex]
            .copyWith(explanation: event.explanation);

        final updatedQuiz = currentState.quiz.copyWith(
          questions: questions,
          updatedAt: DateTime.now(),
          lastEditedBy: _userId,
          lastEditedAt: DateTime.now(),
        );
        emit(currentState.copyWith(quiz: updatedQuiz, hasUnsavedChanges: true));
      }
    }
  }

  // ============ QUESTION CRUD ============

  void _onQuestionAdded(
    QuizEditorQuestionAdded event,
    Emitter<QuizEditorState> emit,
  ) {
    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      final questions = List<QuizQuestion>.from(currentState.quiz.questions);

      final newQuestion =
          event.question ??
          QuizQuestion(
            id: _uuid.v4(),
            question: 'New Question',
            choices: ['Option A', 'Option B', 'Option C', 'Option D'],
            correctIndex: 0,
            explanation: 'Add explanation here',
            orderIndex: questions.length,
          );

      questions.add(newQuestion);

      final updatedQuiz = currentState.quiz.copyWith(
        questions: questions,
        updatedAt: DateTime.now(),
        lastEditedBy: _userId,
        lastEditedAt: DateTime.now(),
      );
      emit(
        currentState.copyWith(
          quiz: updatedQuiz,
          hasUnsavedChanges: true,
          selectedQuestionIndex: questions.length - 1,
        ),
      );
    }
  }

  void _onQuestionDeleted(
    QuizEditorQuestionDeleted event,
    Emitter<QuizEditorState> emit,
  ) {
    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      if (currentState.quiz.questions.length <= 1) {
        emit(
          QuizEditorError(
            message: 'Quiz must have at least one question',
            quiz: currentState.quiz,
          ),
        );
        emit(currentState);
        return;
      }

      final questions = List<QuizQuestion>.from(currentState.quiz.questions);
      if (event.questionIndex >= 0 && event.questionIndex < questions.length) {
        questions.removeAt(event.questionIndex);

        // Update order indices
        for (int i = 0; i < questions.length; i++) {
          questions[i] = questions[i].copyWith(orderIndex: i);
        }

        final updatedQuiz = currentState.quiz.copyWith(
          questions: questions,
          updatedAt: DateTime.now(),
          lastEditedBy: _userId,
          lastEditedAt: DateTime.now(),
        );
        emit(
          currentState.copyWith(
            quiz: updatedQuiz,
            hasUnsavedChanges: true,
            selectedQuestionIndex: null,
          ),
        );
      }
    }
  }

  void _onQuestionsReordered(
    QuizEditorQuestionsReordered event,
    Emitter<QuizEditorState> emit,
  ) {
    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      final questions = List<QuizQuestion>.from(currentState.quiz.questions);

      if (event.oldIndex >= 0 &&
          event.oldIndex < questions.length &&
          event.newIndex >= 0 &&
          event.newIndex <= questions.length) {
        final question = questions.removeAt(event.oldIndex);
        final insertIndex = event.newIndex > event.oldIndex
            ? event.newIndex - 1
            : event.newIndex;
        questions.insert(insertIndex, question);

        // Update order indices
        for (int i = 0; i < questions.length; i++) {
          questions[i] = questions[i].copyWith(orderIndex: i);
        }

        final updatedQuiz = currentState.quiz.copyWith(
          questions: questions,
          updatedAt: DateTime.now(),
          lastEditedBy: _userId,
          lastEditedAt: DateTime.now(),
        );
        emit(currentState.copyWith(quiz: updatedQuiz, hasUnsavedChanges: true));
      }
    }
  }

  // ============ SAVE AND PUBLISH ============

  Future<void> _onSaveAsDraft(
    QuizEditorSaveAsDraft event,
    Emitter<QuizEditorState> emit,
  ) async {
    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      emit(
        QuizEditorSaving(
          quiz: currentState.quiz,
          message: 'Saving as draft...',
        ),
      );

      final quizToSave = currentState.quiz.copyWith(
        status: QuizStatus.draft,
        updatedAt: DateTime.now(),
        lastEditedBy: _userId,
        lastEditedAt: DateTime.now(),
      );

      final result = currentState.originalQuiz == null
          ? await _quizRepository.createQuiz(quizToSave)
          : await _quizRepository.updateQuiz(quizToSave);

      result.fold(
        (failure) => emit(
          QuizEditorError(message: failure.message, quiz: currentState.quiz),
        ),
        (savedQuiz) => emit(
          QuizEditorLoaded(
            quiz: savedQuiz,
            originalQuiz: savedQuiz,
            hasUnsavedChanges: false,
          ),
        ),
      );
    }
  }

  Future<void> _onSubmitForReview(
    QuizEditorSubmitForReview event,
    Emitter<QuizEditorState> emit,
  ) async {
    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      // Validate first
      final errors = _validateQuiz(currentState.quiz);
      if (errors.isNotEmpty) {
        emit(currentState.copyWith(validationErrors: errors));
        return;
      }

      emit(
        QuizEditorSaving(
          quiz: currentState.quiz,
          message: 'Submitting for review...',
        ),
      );

      final result = await _quizRepository.submitForReview(
        quizId: currentState.quiz.id,
        submitterId: _userId,
      );

      result.fold(
        (failure) => emit(
          QuizEditorError(message: failure.message, quiz: currentState.quiz),
        ),
        (updatedQuiz) => emit(
          QuizEditorLoaded(
            quiz: updatedQuiz,
            originalQuiz: updatedQuiz,
            hasUnsavedChanges: false,
          ),
        ),
      );
    }
  }

  Future<void> _onPublish(
    QuizEditorPublish event,
    Emitter<QuizEditorState> emit,
  ) async {
    if (!canPublish) {
      emit(
        const QuizEditorError(
          message: 'You do not have permission to publish quizzes',
        ),
      );
      return;
    }

    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      // Validate first
      final errors = _validateQuiz(currentState.quiz);
      if (errors.isNotEmpty) {
        emit(currentState.copyWith(validationErrors: errors));
        return;
      }

      emit(
        QuizEditorSaving(
          quiz: currentState.quiz,
          message: 'Publishing quiz...',
        ),
      );

      final result = await _quizRepository.publishQuiz(
        quizId: currentState.quiz.id,
        approverId: _userId,
      );

      result.fold(
        (failure) => emit(
          QuizEditorError(message: failure.message, quiz: currentState.quiz),
        ),
        (publishedQuiz) => emit(QuizEditorPublished(quiz: publishedQuiz)),
      );
    }
  }

  Future<void> _onUnpublish(
    QuizEditorUnpublish event,
    Emitter<QuizEditorState> emit,
  ) async {
    if (!canPublish) {
      emit(
        const QuizEditorError(
          message: 'You do not have permission to unpublish quizzes',
        ),
      );
      return;
    }

    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      emit(
        QuizEditorSaving(
          quiz: currentState.quiz,
          message: 'Unpublishing quiz...',
        ),
      );

      final result = await _quizRepository.unpublishQuiz(
        quizId: currentState.quiz.id,
        editorId: _userId,
      );

      result.fold(
        (failure) => emit(
          QuizEditorError(message: failure.message, quiz: currentState.quiz),
        ),
        (updatedQuiz) => emit(
          QuizEditorLoaded(
            quiz: updatedQuiz,
            originalQuiz: updatedQuiz,
            hasUnsavedChanges: false,
          ),
        ),
      );
    }
  }

  Future<void> _onArchive(
    QuizEditorArchive event,
    Emitter<QuizEditorState> emit,
  ) async {
    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      emit(
        QuizEditorSaving(quiz: currentState.quiz, message: 'Archiving quiz...'),
      );

      final result = await _quizRepository.archiveQuiz(
        quizId: currentState.quiz.id,
        editorId: _userId,
      );

      result.fold(
        (failure) => emit(
          QuizEditorError(message: failure.message, quiz: currentState.quiz),
        ),
        (archivedQuiz) => emit(
          QuizEditorLoaded(
            quiz: archivedQuiz,
            originalQuiz: archivedQuiz,
            hasUnsavedChanges: false,
          ),
        ),
      );
    }
  }

  Future<void> _onDelete(
    QuizEditorDelete event,
    Emitter<QuizEditorState> emit,
  ) async {
    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      emit(
        QuizEditorSaving(quiz: currentState.quiz, message: 'Deleting quiz...'),
      );

      final result = await _quizRepository.deleteQuiz(currentState.quiz.id);

      result.fold(
        (failure) => emit(
          QuizEditorError(message: failure.message, quiz: currentState.quiz),
        ),
        (_) => emit(QuizEditorDeleted(quizId: currentState.quiz.id)),
      );
    }
  }

  Future<void> _onDuplicate(
    QuizEditorDuplicate event,
    Emitter<QuizEditorState> emit,
  ) async {
    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      emit(
        QuizEditorSaving(
          quiz: currentState.quiz,
          message: 'Duplicating quiz...',
        ),
      );

      final result = await _quizRepository.duplicateQuiz(
        quizId: currentState.quiz.id,
        creatorId: _userId,
      );

      result.fold(
        (failure) => emit(
          QuizEditorError(message: failure.message, quiz: currentState.quiz),
        ),
        (newQuiz) => emit(QuizEditorDuplicated(newQuiz: newQuiz)),
      );
    }
  }

  // ============ PREVIEW AND VALIDATION ============

  void _onPreviewToggled(
    QuizEditorPreviewToggled event,
    Emitter<QuizEditorState> emit,
  ) {
    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      emit(currentState.copyWith(isPreviewMode: event.isPreviewMode));
    }
  }

  void _onValidationRequested(
    QuizEditorValidationRequested event,
    Emitter<QuizEditorState> emit,
  ) {
    final currentState = state;
    if (currentState is QuizEditorLoaded) {
      final errors = _validateQuiz(currentState.quiz);
      emit(currentState.copyWith(validationErrors: errors));
    }
  }

  void _onDiscardChanges(
    QuizEditorDiscardChanges event,
    Emitter<QuizEditorState> emit,
  ) {
    final currentState = state;
    if (currentState is QuizEditorLoaded && currentState.originalQuiz != null) {
      emit(
        QuizEditorLoaded(
          quiz: currentState.originalQuiz!,
          originalQuiz: currentState.originalQuiz,
          hasUnsavedChanges: false,
        ),
      );
    } else {
      emit(const QuizEditorInitial());
    }
  }

  // ============ VALIDATION ============

  List<QuizValidationError> _validateQuiz(QuizEntity quiz) {
    final errors = <QuizValidationError>[];

    // Quiz-level validation
    if (quiz.title.trim().isEmpty) {
      errors.add(
        const QuizValidationError(
          field: 'title',
          message: 'Quiz title is required',
          type: QuizValidationErrorType.emptyTitle,
        ),
      );
    }

    if (quiz.questions.isEmpty) {
      errors.add(
        const QuizValidationError(
          field: 'questions',
          message: 'Quiz must have at least one question',
          type: QuizValidationErrorType.tooFewQuestions,
        ),
      );
    }

    // Question-level validation
    for (int i = 0; i < quiz.questions.length; i++) {
      final question = quiz.questions[i];

      if (question.question.trim().isEmpty) {
        errors.add(
          QuizValidationError(
            questionIndex: i,
            field: 'question',
            message: 'Question ${i + 1} text is empty',
            type: QuizValidationErrorType.emptyQuestion,
          ),
        );
      }

      if (question.choices.length < 2) {
        errors.add(
          QuizValidationError(
            questionIndex: i,
            field: 'choices',
            message: 'Question ${i + 1} must have at least 2 options',
            type: QuizValidationErrorType.tooFewOptions,
          ),
        );
      }

      for (int j = 0; j < question.choices.length; j++) {
        if (question.choices[j].trim().isEmpty) {
          errors.add(
            QuizValidationError(
              questionIndex: i,
              field: 'choices[$j]',
              message: 'Question ${i + 1}, Option ${j + 1} is empty',
              type: QuizValidationErrorType.emptyOption,
            ),
          );
        }
      }

      // Check for duplicate options
      final uniqueChoices = question.choices
          .map((c) => c.trim().toLowerCase())
          .toSet();
      if (uniqueChoices.length != question.choices.length) {
        errors.add(
          QuizValidationError(
            questionIndex: i,
            field: 'choices',
            message: 'Question ${i + 1} has duplicate options',
            type: QuizValidationErrorType.duplicateOptions,
          ),
        );
      }

      if (question.correctIndex < 0 ||
          question.correctIndex >= question.choices.length) {
        errors.add(
          QuizValidationError(
            questionIndex: i,
            field: 'correctIndex',
            message: 'Question ${i + 1} has invalid correct answer',
            type: QuizValidationErrorType.invalidCorrectIndex,
          ),
        );
      }

      if (question.explanation.trim().isEmpty) {
        errors.add(
          QuizValidationError(
            questionIndex: i,
            field: 'explanation',
            message: 'Question ${i + 1} explanation is empty',
            type: QuizValidationErrorType.emptyExplanation,
          ),
        );
      }
    }

    return errors;
  }
}
