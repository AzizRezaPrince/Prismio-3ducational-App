import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../../../lessons/domain/repositories/lessons_repository.dart';
import '../../../quiz/domain/repositories/quiz_repository.dart';
import 'home_event.dart';
import 'home_state.dart';

/// Home BLoC for managing homepage state with independent section loading
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final LessonsRepository _lessonsRepository;
  final QuizRepository _quizRepository;

  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;

  HomeBloc({
    required LessonsRepository lessonsRepository,
    required QuizRepository quizRepository,
  }) : _lessonsRepository = lessonsRepository,
       _quizRepository = quizRepository,
       super(HomeState.initial()) {
    // Register event handlers
    on<HomeLoadRequested>(_onLoadRequested);
    on<HomeRefreshRequested>(_onRefreshRequested);
    on<HomeContinueLearningLoadRequested>(_onContinueLearningLoadRequested);
    on<HomeRecommendedLoadRequested>(_onRecommendedLoadRequested);
    on<HomePopularModelsLoadRequested>(_onPopularModelsLoadRequested);
    on<HomeQuickQuizLoadRequested>(_onQuickQuizLoadRequested);
    on<HomeOfflineDownloadsLoadRequested>(_onOfflineDownloadsLoadRequested);
    on<HomeProgressLoadRequested>(_onProgressLoadRequested);
    on<HomeConnectivityChanged>(_onConnectivityChanged);
    on<HomeTabChanged>(_onTabChanged);

    // Listen to connectivity changes
    _initConnectivity();
  }

  void _initConnectivity() {
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen((
      results,
    ) {
      final isOnline =
          results.isNotEmpty && !results.contains(ConnectivityResult.none);
      add(HomeConnectivityChanged(isOnline: isOnline));
    });
  }

  /// Load all sections in parallel
  Future<void> _onLoadRequested(
    HomeLoadRequested event,
    Emitter<HomeState> emit,
  ) async {
    // Trigger all section loads in parallel
    add(const HomeContinueLearningLoadRequested());
    add(const HomeRecommendedLoadRequested());
    add(const HomePopularModelsLoadRequested());
    add(const HomeQuickQuizLoadRequested());
    add(const HomeOfflineDownloadsLoadRequested());
    add(const HomeProgressLoadRequested());
  }

  /// Refresh all sections
  Future<void> _onRefreshRequested(
    HomeRefreshRequested event,
    Emitter<HomeState> emit,
  ) async {
    add(const HomeLoadRequested());
  }

  /// Load continue learning section
  Future<void> _onContinueLearningLoadRequested(
    HomeContinueLearningLoadRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(
      state.copyWith(
        isContinueLearningLoading: true,
        clearContinueLearningError: true,
      ),
    );

    try {
      // Get the last viewed lesson from repository
      // This is a simplified example - in production, you'd track last viewed lesson
      final result = await _lessonsRepository.getFeaturedLessons(limit: 1);

      result.fold(
        (failure) => emit(
          state.copyWith(
            isContinueLearningLoading: false,
            continueLearningError: failure.message,
          ),
        ),
        (lessons) => emit(
          state.copyWith(
            isContinueLearningLoading: false,
            continueLearningLesson: lessons.isNotEmpty ? lessons.first : null,
            continueLearningProgress: 0.35, // Demo progress
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isContinueLearningLoading: false,
          continueLearningError: 'Failed to load continue learning',
        ),
      );
    }
  }

  /// Load recommended lessons section
  Future<void> _onRecommendedLoadRequested(
    HomeRecommendedLoadRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(
      state.copyWith(isRecommendedLoading: true, clearRecommendedError: true),
    );

    try {
      final result = await _lessonsRepository.getFeaturedLessons(limit: 5);

      result.fold(
        (failure) => emit(
          state.copyWith(
            isRecommendedLoading: false,
            recommendedError: failure.message,
          ),
        ),
        (lessons) => emit(
          state.copyWith(
            isRecommendedLoading: false,
            recommendedLessons: lessons,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isRecommendedLoading: false,
          recommendedError: 'Failed to load recommendations',
        ),
      );
    }
  }

  /// Load popular 3D models section
  Future<void> _onPopularModelsLoadRequested(
    HomePopularModelsLoadRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(
      state.copyWith(
        isPopularModelsLoading: true,
        clearPopularModelsError: true,
      ),
    );

    try {
      // In a real app, you'd have a separate models repository
      // For now, we'll create demo data from lessons with 3D models
      final result = await _lessonsRepository.getLessons(limit: 6);

      result.fold(
        (failure) => emit(
          state.copyWith(
            isPopularModelsLoading: false,
            popularModelsError: failure.message,
          ),
        ),
        (lessons) {
          // Convert lessons with models to Model3DEntity
          final models = lessons
              .where((l) => l.has3DModels)
              .take(4)
              .map(
                (l) => Model3DEntity(
                  id: l.modelIds.isNotEmpty ? l.modelIds.first : l.id,
                  name: l.title,
                  thumbnailUrl: l.thumbnailUrl ?? '',
                  category: l.category,
                  viewCount: l.viewCount,
                  lessonId: l.id,
                ),
              )
              .toList();

          // Add demo models if not enough
          if (models.length < 4) {
            models.addAll(
              [
                const Model3DEntity(
                  id: 'model_1',
                  name: 'Binary Search Tree',
                  thumbnailUrl:
                      'https://images.unsplash.com/photo-1558494949-ef010cbdcc31?w=400&q=80',
                  category: 'Data Structures',
                  viewCount: 1250,
                ),
                const Model3DEntity(
                  id: 'model_2',
                  name: 'Linked List',
                  thumbnailUrl:
                      'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?w=400&q=80',
                  category: 'Data Structures',
                  viewCount: 980,
                ),
                const Model3DEntity(
                  id: 'model_3',
                  name: 'Stack & Queue',
                  thumbnailUrl:
                      'https://images.unsplash.com/photo-1555949963-aa79dcee981c?w=400&q=80',
                  category: 'Data Structures',
                  viewCount: 856,
                ),
                const Model3DEntity(
                  id: 'model_4',
                  name: 'Graph Traversal',
                  thumbnailUrl:
                      'https://images.unsplash.com/photo-1509228468518-180dd4864904?w=400&q=80',
                  category: 'Algorithms',
                  viewCount: 742,
                ),
              ].take(4 - models.length),
            );
          }

          emit(
            state.copyWith(
              isPopularModelsLoading: false,
              popularModels: models.take(4).toList(),
            ),
          );
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          isPopularModelsLoading: false,
          popularModelsError: 'Failed to load 3D models',
        ),
      );
    }
  }

  /// Load quick quiz section
  Future<void> _onQuickQuizLoadRequested(
    HomeQuickQuizLoadRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(isQuickQuizLoading: true, clearQuickQuizError: true));

    try {
      final result = await _quizRepository.getApprovedQuizzes(limit: 1);

      result.fold(
        (failure) => emit(
          state.copyWith(
            isQuickQuizLoading: false,
            quickQuizError: failure.message,
          ),
        ),
        (quizzes) => emit(
          state.copyWith(
            isQuickQuizLoading: false,
            quickQuiz: quizzes.isNotEmpty ? quizzes.first : null,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isQuickQuizLoading: false,
          quickQuizError: 'Failed to load quiz',
        ),
      );
    }
  }

  /// Load offline downloads section
  Future<void> _onOfflineDownloadsLoadRequested(
    HomeOfflineDownloadsLoadRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(
      state.copyWith(
        isOfflineDownloadsLoading: true,
        clearOfflineDownloadsError: true,
      ),
    );

    try {
      final result = await _lessonsRepository.getDownloadedLessons();

      result.fold(
        (failure) => emit(
          state.copyWith(
            isOfflineDownloadsLoading: false,
            offlineDownloadsError: failure.message,
          ),
        ),
        (lessons) => emit(
          state.copyWith(
            isOfflineDownloadsLoading: false,
            offlineDownloads: lessons,
            pendingDownloadsCount: 0, // Would come from download manager
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isOfflineDownloadsLoading: false,
          offlineDownloadsError: 'Failed to load downloads',
        ),
      );
    }
  }

  /// Load progress snapshot section
  Future<void> _onProgressLoadRequested(
    HomeProgressLoadRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(isProgressLoading: true, clearProgressError: true));

    try {
      // In a real app, you'd aggregate this from user's progress data
      // For demo, we'll create sample progress
      await Future.delayed(const Duration(milliseconds: 300));

      emit(
        state.copyWith(
          isProgressLoading: false,
          progressSnapshot: const ProgressSnapshot(
            lessonsCompleted: 12,
            totalLessons: 25,
            quizzesCompleted: 8,
            totalQuizzes: 15,
            averageQuizScore: 78.5,
            currentStreak: 5,
            totalTimeSpentMinutes: 320,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isProgressLoading: false,
          progressError: 'Failed to load progress',
        ),
      );
    }
  }

  /// Handle connectivity changes
  void _onConnectivityChanged(
    HomeConnectivityChanged event,
    Emitter<HomeState> emit,
  ) {
    emit(state.copyWith(isOnline: event.isOnline));
  }

  /// Handle tab changes
  void _onTabChanged(HomeTabChanged event, Emitter<HomeState> emit) {
    emit(state.copyWith(selectedTabIndex: event.tabIndex));
  }

  @override
  Future<void> close() {
    _connectivitySubscription?.cancel();
    return super.close();
  }
}
