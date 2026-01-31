import 'package:equatable/equatable.dart';
import '../../../lessons/domain/entities/lesson_entity.dart';
import '../../../quiz/domain/entities/quiz_entity.dart';

/// Home page state with independent loading for each section
class HomeState extends Equatable {
  // Navigation state
  final int selectedTabIndex;

  // Connectivity state
  final bool isOnline;
  final bool isSyncing;

  // Continue Learning section
  final LessonEntity? continueLearningLesson;
  final double continueLearningProgress;
  final bool isContinueLearningLoading;
  final String? continueLearningError;

  // Recommended Lessons section
  final List<LessonEntity> recommendedLessons;
  final bool isRecommendedLoading;
  final String? recommendedError;

  // Popular 3D Models section
  final List<Model3DEntity> popularModels;
  final bool isPopularModelsLoading;
  final String? popularModelsError;

  // Quick Quiz section
  final QuizEntity? quickQuiz;
  final bool isQuickQuizLoading;
  final String? quickQuizError;

  // Offline Downloads section
  final List<LessonEntity> offlineDownloads;
  final int pendingDownloadsCount;
  final bool isOfflineDownloadsLoading;
  final String? offlineDownloadsError;

  // Progress Snapshot section
  final ProgressSnapshot? progressSnapshot;
  final bool isProgressLoading;
  final String? progressError;

  const HomeState({
    this.selectedTabIndex = 0,
    this.isOnline = true,
    this.isSyncing = false,
    this.continueLearningLesson,
    this.continueLearningProgress = 0.0,
    this.isContinueLearningLoading = false,
    this.continueLearningError,
    this.recommendedLessons = const [],
    this.isRecommendedLoading = false,
    this.recommendedError,
    this.popularModels = const [],
    this.isPopularModelsLoading = false,
    this.popularModelsError,
    this.quickQuiz,
    this.isQuickQuizLoading = false,
    this.quickQuizError,
    this.offlineDownloads = const [],
    this.pendingDownloadsCount = 0,
    this.isOfflineDownloadsLoading = false,
    this.offlineDownloadsError,
    this.progressSnapshot,
    this.isProgressLoading = false,
    this.progressError,
  });

  /// Initial state
  factory HomeState.initial() => const HomeState();

  /// Check if any section is loading
  bool get isAnyLoading =>
      isContinueLearningLoading ||
      isRecommendedLoading ||
      isPopularModelsLoading ||
      isQuickQuizLoading ||
      isOfflineDownloadsLoading ||
      isProgressLoading;

  /// Check if all sections have loaded at least once
  bool get isFullyLoaded =>
      !isContinueLearningLoading &&
      !isRecommendedLoading &&
      !isPopularModelsLoading &&
      !isQuickQuizLoading &&
      !isOfflineDownloadsLoading &&
      !isProgressLoading;

  HomeState copyWith({
    int? selectedTabIndex,
    bool? isOnline,
    bool? isSyncing,
    LessonEntity? continueLearningLesson,
    double? continueLearningProgress,
    bool? isContinueLearningLoading,
    String? continueLearningError,
    List<LessonEntity>? recommendedLessons,
    bool? isRecommendedLoading,
    String? recommendedError,
    List<Model3DEntity>? popularModels,
    bool? isPopularModelsLoading,
    String? popularModelsError,
    QuizEntity? quickQuiz,
    bool? isQuickQuizLoading,
    String? quickQuizError,
    List<LessonEntity>? offlineDownloads,
    int? pendingDownloadsCount,
    bool? isOfflineDownloadsLoading,
    String? offlineDownloadsError,
    ProgressSnapshot? progressSnapshot,
    bool? isProgressLoading,
    String? progressError,
    // Clear options for nullable fields
    bool clearContinueLearningLesson = false,
    bool clearContinueLearningError = false,
    bool clearRecommendedError = false,
    bool clearPopularModelsError = false,
    bool clearQuickQuiz = false,
    bool clearQuickQuizError = false,
    bool clearOfflineDownloadsError = false,
    bool clearProgressSnapshot = false,
    bool clearProgressError = false,
  }) {
    return HomeState(
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      isOnline: isOnline ?? this.isOnline,
      isSyncing: isSyncing ?? this.isSyncing,
      continueLearningLesson: clearContinueLearningLesson
          ? null
          : (continueLearningLesson ?? this.continueLearningLesson),
      continueLearningProgress:
          continueLearningProgress ?? this.continueLearningProgress,
      isContinueLearningLoading:
          isContinueLearningLoading ?? this.isContinueLearningLoading,
      continueLearningError: clearContinueLearningError
          ? null
          : (continueLearningError ?? this.continueLearningError),
      recommendedLessons: recommendedLessons ?? this.recommendedLessons,
      isRecommendedLoading: isRecommendedLoading ?? this.isRecommendedLoading,
      recommendedError: clearRecommendedError
          ? null
          : (recommendedError ?? this.recommendedError),
      popularModels: popularModels ?? this.popularModels,
      isPopularModelsLoading:
          isPopularModelsLoading ?? this.isPopularModelsLoading,
      popularModelsError: clearPopularModelsError
          ? null
          : (popularModelsError ?? this.popularModelsError),
      quickQuiz: clearQuickQuiz ? null : (quickQuiz ?? this.quickQuiz),
      isQuickQuizLoading: isQuickQuizLoading ?? this.isQuickQuizLoading,
      quickQuizError: clearQuickQuizError
          ? null
          : (quickQuizError ?? this.quickQuizError),
      offlineDownloads: offlineDownloads ?? this.offlineDownloads,
      pendingDownloadsCount:
          pendingDownloadsCount ?? this.pendingDownloadsCount,
      isOfflineDownloadsLoading:
          isOfflineDownloadsLoading ?? this.isOfflineDownloadsLoading,
      offlineDownloadsError: clearOfflineDownloadsError
          ? null
          : (offlineDownloadsError ?? this.offlineDownloadsError),
      progressSnapshot: clearProgressSnapshot
          ? null
          : (progressSnapshot ?? this.progressSnapshot),
      isProgressLoading: isProgressLoading ?? this.isProgressLoading,
      progressError: clearProgressError
          ? null
          : (progressError ?? this.progressError),
    );
  }

  @override
  List<Object?> get props => [
    selectedTabIndex,
    isOnline,
    isSyncing,
    continueLearningLesson,
    continueLearningProgress,
    isContinueLearningLoading,
    continueLearningError,
    recommendedLessons,
    isRecommendedLoading,
    recommendedError,
    popularModels,
    isPopularModelsLoading,
    popularModelsError,
    quickQuiz,
    isQuickQuizLoading,
    quickQuizError,
    offlineDownloads,
    pendingDownloadsCount,
    isOfflineDownloadsLoading,
    offlineDownloadsError,
    progressSnapshot,
    isProgressLoading,
    progressError,
  ];
}

/// Simple 3D Model entity for popular models section
class Model3DEntity extends Equatable {
  final String id;
  final String name;
  final String thumbnailUrl;
  final String category;
  final int viewCount;
  final String? lessonId;

  const Model3DEntity({
    required this.id,
    required this.name,
    required this.thumbnailUrl,
    required this.category,
    this.viewCount = 0,
    this.lessonId,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    thumbnailUrl,
    category,
    viewCount,
    lessonId,
  ];
}

/// Progress snapshot for user's learning progress
class ProgressSnapshot extends Equatable {
  final int lessonsCompleted;
  final int totalLessons;
  final int quizzesCompleted;
  final int totalQuizzes;
  final double averageQuizScore;
  final int currentStreak;
  final int totalTimeSpentMinutes;

  const ProgressSnapshot({
    this.lessonsCompleted = 0,
    this.totalLessons = 0,
    this.quizzesCompleted = 0,
    this.totalQuizzes = 0,
    this.averageQuizScore = 0.0,
    this.currentStreak = 0,
    this.totalTimeSpentMinutes = 0,
  });

  double get lessonsProgressPercentage =>
      totalLessons > 0 ? (lessonsCompleted / totalLessons) * 100 : 0.0;

  double get quizzesProgressPercentage =>
      totalQuizzes > 0 ? (quizzesCompleted / totalQuizzes) * 100 : 0.0;

  @override
  List<Object?> get props => [
    lessonsCompleted,
    totalLessons,
    quizzesCompleted,
    totalQuizzes,
    averageQuizScore,
    currentStreak,
    totalTimeSpentMinutes,
  ];
}
