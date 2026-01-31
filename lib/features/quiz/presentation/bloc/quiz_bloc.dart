import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/quiz_entity.dart';
import '../../domain/repositories/quiz_repository.dart';
import '../../data/models/quiz_model.dart';
import 'quiz_event.dart';
import 'quiz_state.dart';

/// Quiz BLoC for managing quiz state
class QuizBloc extends Bloc<QuizEvent, QuizState> {
  final QuizRepository _quizRepository;
  final String _userId;
  Timer? _timer;
  int _totalTimeSpent = 0;

  QuizBloc({required QuizRepository quizRepository, required String userId})
    : _quizRepository = quizRepository,
      _userId = userId,
      super(const QuizInitial()) {
    on<QuizLoadRequested>(_onLoadRequested);
    on<QuizForLessonLoadRequested>(_onForLessonLoadRequested);
    on<QuizListLoadRequested>(_onListLoadRequested);
    on<QuizGenerateRequested>(_onGenerateRequested);
    on<QuizStarted>(_onStarted);
    on<QuizQuestionAnswered>(_onQuestionAnswered);
    on<QuizNextQuestion>(_onNextQuestion);
    on<QuizPreviousQuestion>(_onPreviousQuestion);
    on<QuizSubmitted>(_onSubmitted);
    on<QuizTimerTick>(_onTimerTick);
    on<QuizPendingLoadRequested>(_onPendingLoadRequested);
    on<QuizApproved>(_onApproved);
    on<QuizRejected>(_onRejected);
    on<QuizCreateRequested>(_onCreateRequested);
    on<QuizHistoryLoadRequested>(_onHistoryLoadRequested);
  }

  Future<void> _onLoadRequested(
    QuizLoadRequested event,
    Emitter<QuizState> emit,
  ) async {
    emit(const QuizLoading());

    final result = await _quizRepository.getQuizById(event.quizId);

    result.fold(
      (failure) => emit(QuizError(message: failure.message)),
      (quiz) => emit(QuizLoaded(quiz: quiz)),
    );
  }

  Future<void> _onListLoadRequested(
    QuizListLoadRequested event,
    Emitter<QuizState> emit,
  ) async {
    emit(const QuizLoading());

    debugPrint('DEBUG BLOC: Loading quizzes...');
    final result = await _quizRepository.getApprovedQuizzes();

    result.fold(
      (failure) {
        debugPrint('DEBUG BLOC: Failed to load quizzes: ${failure.message}');
        emit(QuizError(message: failure.message));
      },
      (quizzes) {
        debugPrint('DEBUG BLOC: Loaded ${quizzes.length} quizzes');
        emit(QuizListLoaded(quizzes: quizzes));
      },
    );
  }

  Future<void> _onForLessonLoadRequested(
    QuizForLessonLoadRequested event,
    Emitter<QuizState> emit,
  ) async {
    emit(const QuizLoading());

    final result = await _quizRepository.getQuizzesForLesson(event.lessonId);

    result.fold(
      (failure) => emit(QuizError(message: failure.message)),
      (quizzes) => emit(
        QuizzesForLessonLoaded(quizzes: quizzes, lessonId: event.lessonId),
      ),
    );
  }

  Future<void> _onGenerateRequested(
    QuizGenerateRequested event,
    Emitter<QuizState> emit,
  ) async {
    emit(const QuizGenerating());

    final result = await _quizRepository.generateQuizQuestions(
      lessonId: event.lessonId,
      lessonContent: event.lessonContent,
      questionCount: event.questionCount,
      difficulty: event.difficulty,
    );

    result.fold(
      (failure) => emit(QuizError(message: failure.message)),
      (questions) => emit(
        QuizQuestionsGenerated(questions: questions, lessonId: event.lessonId),
      ),
    );
  }

  Future<void> _onStarted(QuizStarted event, Emitter<QuizState> emit) async {
    final result = await _quizRepository.getQuizById(event.quizId);

    result.fold((failure) => emit(QuizError(message: failure.message)), (quiz) {
      _totalTimeSpent = 0;
      emit(
        QuizInProgress(
          quiz: quiz,
          currentQuestionIndex: 0,
          answers: {},
          remainingSeconds: quiz.timePerQuestion,
        ),
      );
      _startTimer(quiz.timePerQuestion);
    });
  }

  void _startTimer(int seconds) {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _totalTimeSpent++;
      final state = this.state;
      if (state is QuizInProgress) {
        if (state.remainingSeconds > 0) {
          add(QuizTimerTick(remainingSeconds: state.remainingSeconds - 1));
        } else {
          // Time's up for this question, move to next or submit
          if (state.isLastQuestion) {
            add(const QuizSubmitted());
          } else {
            add(const QuizNextQuestion());
          }
        }
      }
    });
  }

  Future<void> _onQuestionAnswered(
    QuizQuestionAnswered event,
    Emitter<QuizState> emit,
  ) async {
    final state = this.state;
    if (state is QuizInProgress) {
      final newAnswers = Map<int, int>.from(state.answers);
      newAnswers[event.questionIndex] = event.selectedIndex;

      emit(state.copyWith(answers: newAnswers));
    }
  }

  Future<void> _onNextQuestion(
    QuizNextQuestion event,
    Emitter<QuizState> emit,
  ) async {
    final state = this.state;
    if (state is QuizInProgress && !state.isLastQuestion) {
      emit(
        state.copyWith(
          currentQuestionIndex: state.currentQuestionIndex + 1,
          remainingSeconds: state.quiz.timePerQuestion,
        ),
      );
      _startTimer(state.quiz.timePerQuestion);
    }
  }

  Future<void> _onPreviousQuestion(
    QuizPreviousQuestion event,
    Emitter<QuizState> emit,
  ) async {
    final state = this.state;
    if (state is QuizInProgress && !state.isFirstQuestion) {
      emit(
        state.copyWith(
          currentQuestionIndex: state.currentQuestionIndex - 1,
          remainingSeconds: state.quiz.timePerQuestion,
        ),
      );
      _startTimer(state.quiz.timePerQuestion);
    }
  }

  Future<void> _onTimerTick(
    QuizTimerTick event,
    Emitter<QuizState> emit,
  ) async {
    final state = this.state;
    if (state is QuizInProgress) {
      emit(
        state.copyWith(
          remainingSeconds: event.remainingSeconds,
          totalTimeSpent: _totalTimeSpent,
        ),
      );
    }
  }

  Future<void> _onSubmitted(
    QuizSubmitted event,
    Emitter<QuizState> emit,
  ) async {
    _timer?.cancel();

    final state = this.state;
    if (state is! QuizInProgress) return;

    emit(const QuizLoading());

    // Build answers list
    final answers = <QuizAnswer>[];
    for (var i = 0; i < state.quiz.questions.length; i++) {
      final question = state.quiz.questions[i];
      final selectedIndex = state.answers[i] ?? -1;
      answers.add(
        QuizAnswerModel(
          questionId: question.id,
          selectedIndex: selectedIndex,
          correctIndex: question.correctIndex,
          isCorrect: selectedIndex == question.correctIndex,
        ),
      );
    }

    final result = await _quizRepository.submitQuizAttempt(
      quizId: state.quiz.id,
      lessonId: state.quiz.lessonId,
      userId: _userId,
      answers: answers,
      timeSpent: _totalTimeSpent,
    );

    result.fold(
      (failure) => emit(QuizError(message: failure.message)),
      (attempt) => emit(QuizCompleted(attempt: attempt, quiz: state.quiz)),
    );
  }

  Future<void> _onPendingLoadRequested(
    QuizPendingLoadRequested event,
    Emitter<QuizState> emit,
  ) async {
    emit(const QuizLoading());

    final result = await _quizRepository.getPendingQuizzes();

    result.fold(
      (failure) => emit(QuizError(message: failure.message)),
      (quizzes) => emit(QuizPendingLoaded(quizzes: quizzes)),
    );
  }

  Future<void> _onApproved(QuizApproved event, Emitter<QuizState> emit) async {
    emit(const QuizLoading());

    final result = await _quizRepository.approveQuiz(
      quizId: event.quizId,
      approverId: _userId,
    );

    result.fold((failure) => emit(QuizError(message: failure.message)), (_) {
      emit(QuizApproveSuccess(quizId: event.quizId));
      add(const QuizPendingLoadRequested());
    });
  }

  Future<void> _onRejected(QuizRejected event, Emitter<QuizState> emit) async {
    emit(const QuizLoading());

    final result = await _quizRepository.rejectQuiz(
      quizId: event.quizId,
      reason: event.reason,
    );

    result.fold(
      (failure) => emit(QuizError(message: failure.message)),
      (_) => add(const QuizPendingLoadRequested()),
    );
  }

  Future<void> _onCreateRequested(
    QuizCreateRequested event,
    Emitter<QuizState> emit,
  ) async {
    emit(const QuizLoading());

    final result = await _quizRepository.createQuiz(event.quiz);

    result.fold(
      (failure) => emit(QuizError(message: failure.message)),
      (quiz) => emit(QuizCreated(quiz: quiz)),
    );
  }

  Future<void> _onHistoryLoadRequested(
    QuizHistoryLoadRequested event,
    Emitter<QuizState> emit,
  ) async {
    emit(const QuizLoading());

    final result = await _quizRepository.getUserQuizAttempts(
      event.userId,
      lessonId: event.lessonId,
    );

    result.fold(
      (failure) => emit(QuizError(message: failure.message)),
      (attempts) => emit(QuizHistoryLoaded(attempts: attempts)),
    );
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
