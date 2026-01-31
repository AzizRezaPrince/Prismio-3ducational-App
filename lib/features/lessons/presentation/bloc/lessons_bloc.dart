import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/lesson_entity.dart';
import '../../domain/repositories/lessons_repository.dart';
import 'lessons_event.dart';
import 'lessons_state.dart';

/// Lessons BLoC for managing lessons state
class LessonsBloc extends Bloc<LessonsEvent, LessonsState> {
  final LessonsRepository _lessonsRepository;
  final String? _userId;

  List<LessonEntity> _currentLessons = [];
  String? _lastDocumentId;
  String? _currentCategory;
  String? _currentDifficulty;

  LessonsBloc({required LessonsRepository lessonsRepository, String? userId})
    : _lessonsRepository = lessonsRepository,
      _userId = userId,
      super(const LessonsInitial()) {
    on<LessonsLoadRequested>(_onLessonsLoadRequested);
    on<LessonsFeaturedLoadRequested>(_onFeaturedLoadRequested);
    on<LessonDetailsLoadRequested>(_onDetailsLoadRequested);
    on<LessonsSearchRequested>(_onSearchRequested);
    on<LessonBookmarkToggled>(_onBookmarkToggled);
    on<LessonDownloadRequested>(_onDownloadRequested);
    on<LessonDownloadRemoved>(_onDownloadRemoved);
    on<LessonsDownloadedLoadRequested>(_onDownloadedLoadRequested);
    on<LessonsBookmarkedLoadRequested>(_onBookmarkedLoadRequested);
    on<LessonViewedMarked>(_onViewedMarked);
    on<LessonCompletedMarked>(_onCompletedMarked);
    on<LessonsCategoriesLoadRequested>(_onCategoriesLoadRequested);
    on<LessonsLoadMoreRequested>(_onLoadMoreRequested);
  }

  Future<void> _onLessonsLoadRequested(
    LessonsLoadRequested event,
    Emitter<LessonsState> emit,
  ) async {
    emit(const LessonsLoading());

    if (event.refresh) {
      _currentLessons = [];
      _lastDocumentId = null;
    }

    _currentCategory = event.category;
    _currentDifficulty = event.difficulty;

    final result = await _lessonsRepository.getLessons(
      category: event.category,
      difficulty: event.difficulty,
      isPremium: event.isPremium,
    );

    result.fold((failure) => emit(LessonsError(message: failure.message)), (
      lessons,
    ) {
      _currentLessons = lessons;
      _lastDocumentId = lessons.isNotEmpty ? lessons.last.id : null;
      emit(
        LessonsLoaded(
          lessons: lessons,
          hasMore: lessons.length >= 20,
          lastDocumentId: _lastDocumentId,
        ),
      );
    });
  }

  Future<void> _onFeaturedLoadRequested(
    LessonsFeaturedLoadRequested event,
    Emitter<LessonsState> emit,
  ) async {
    emit(const LessonsLoading());

    final result = await _lessonsRepository.getFeaturedLessons();

    result.fold(
      (failure) => emit(LessonsError(message: failure.message)),
      (lessons) => emit(LessonsFeaturedLoaded(lessons: lessons)),
    );
  }

  Future<void> _onDetailsLoadRequested(
    LessonDetailsLoadRequested event,
    Emitter<LessonsState> emit,
  ) async {
    emit(const LessonsLoading());

    final result = await _lessonsRepository.getLessonById(event.lessonId);

    result.fold(
      (failure) => emit(LessonsError(message: failure.message)),
      (lesson) => emit(LessonDetailsLoaded(lesson: lesson)),
    );
  }

  Future<void> _onSearchRequested(
    LessonsSearchRequested event,
    Emitter<LessonsState> emit,
  ) async {
    emit(const LessonsLoading());

    final result = await _lessonsRepository.searchLessons(event.query);

    result.fold(
      (failure) => emit(LessonsError(message: failure.message)),
      (lessons) =>
          emit(LessonsSearchResults(lessons: lessons, query: event.query)),
    );
  }

  Future<void> _onBookmarkToggled(
    LessonBookmarkToggled event,
    Emitter<LessonsState> emit,
  ) async {
    if (_userId == null) {
      emit(const LessonsError(message: 'Please sign in to bookmark lessons'));
      return;
    }

    final result = await _lessonsRepository.toggleBookmark(
      userId: _userId,
      lessonId: event.lessonId,
      isBookmarked: event.isBookmarked,
    );

    result.fold(
      (failure) => emit(LessonsError(message: failure.message)),
      (_) => emit(
        LessonBookmarkToggleSuccess(
          lessonId: event.lessonId,
          isBookmarked: event.isBookmarked,
        ),
      ),
    );
  }

  Future<void> _onDownloadRequested(
    LessonDownloadRequested event,
    Emitter<LessonsState> emit,
  ) async {
    emit(LessonDownloading(lessonId: event.lessonId));

    final result = await _lessonsRepository.downloadLesson(event.lessonId);

    result.fold(
      (failure) => emit(LessonsError(message: failure.message)),
      (_) => emit(LessonDownloaded(lessonId: event.lessonId)),
    );
  }

  Future<void> _onDownloadRemoved(
    LessonDownloadRemoved event,
    Emitter<LessonsState> emit,
  ) async {
    final result = await _lessonsRepository.removeDownloadedLesson(
      event.lessonId,
    );

    result.fold(
      (failure) => emit(LessonsError(message: failure.message)),
      (_) => add(const LessonsDownloadedLoadRequested()),
    );
  }

  Future<void> _onDownloadedLoadRequested(
    LessonsDownloadedLoadRequested event,
    Emitter<LessonsState> emit,
  ) async {
    emit(const LessonsLoading());

    final result = await _lessonsRepository.getDownloadedLessons();

    result.fold(
      (failure) => emit(LessonsError(message: failure.message)),
      (lessons) => emit(LessonsDownloadedLoaded(lessons: lessons)),
    );
  }

  Future<void> _onBookmarkedLoadRequested(
    LessonsBookmarkedLoadRequested event,
    Emitter<LessonsState> emit,
  ) async {
    emit(const LessonsLoading());

    final result = await _lessonsRepository.getBookmarkedLessons(event.userId);

    result.fold(
      (failure) => emit(LessonsError(message: failure.message)),
      (lessons) => emit(LessonsBookmarkedLoaded(lessons: lessons)),
    );
  }

  Future<void> _onViewedMarked(
    LessonViewedMarked event,
    Emitter<LessonsState> emit,
  ) async {
    if (_userId == null) return;

    await _lessonsRepository.markLessonViewed(
      userId: _userId,
      lessonId: event.lessonId,
    );
  }

  Future<void> _onCompletedMarked(
    LessonCompletedMarked event,
    Emitter<LessonsState> emit,
  ) async {
    if (_userId == null) return;

    await _lessonsRepository.markLessonCompleted(
      userId: _userId,
      lessonId: event.lessonId,
    );
  }

  Future<void> _onCategoriesLoadRequested(
    LessonsCategoriesLoadRequested event,
    Emitter<LessonsState> emit,
  ) async {
    final result = await _lessonsRepository.getCategoriesWithCount();

    result.fold(
      (failure) => emit(LessonsError(message: failure.message)),
      (categories) => emit(LessonsCategoriesLoaded(categories: categories)),
    );
  }

  Future<void> _onLoadMoreRequested(
    LessonsLoadMoreRequested event,
    Emitter<LessonsState> emit,
  ) async {
    if (_lastDocumentId == null) return;

    final result = await _lessonsRepository.getLessons(
      category: _currentCategory,
      difficulty: _currentDifficulty,
      lastDocumentId: _lastDocumentId,
    );

    result.fold((failure) => emit(LessonsError(message: failure.message)), (
      lessons,
    ) {
      _currentLessons = [..._currentLessons, ...lessons];
      _lastDocumentId = lessons.isNotEmpty ? lessons.last.id : null;
      emit(
        LessonsLoaded(
          lessons: _currentLessons,
          hasMore: lessons.length >= 20,
          lastDocumentId: _lastDocumentId,
        ),
      );
    });
  }
}
