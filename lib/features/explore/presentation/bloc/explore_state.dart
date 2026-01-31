import 'package:equatable/equatable.dart';
import '../../domain/entities/subject_entity.dart';
import '../../domain/entities/explore_model_entity.dart';
import '../../domain/repositories/explore_repository.dart';
import '../../../lessons/domain/entities/lesson_entity.dart';

/// Explore state with independent loading flags
class ExploreState extends Equatable {
  // Subjects
  final List<SubjectEntity> subjects;
  final bool isSubjectsLoading;
  final String? subjectsError;

  // Models
  final List<ExploreModelEntity> models;
  final bool isModelsLoading;
  final String? modelsError;
  final bool hasMoreModels;
  final String? lastModelId;

  // Featured models
  final List<ExploreModelEntity> featuredModels;
  final bool isFeaturedLoading;

  // Selected model details
  final ExploreModelEntity? selectedModel;
  final bool isSelectedModelLoading;
  final String? selectedModelError;

  // Model lessons
  final List<LessonEntity> modelLessons;
  final bool isLessonsLoading;
  final String? lessonsError;

  // Search
  final String searchQuery;
  final ExploreSearchResult? searchResults;
  final bool isSearching;
  final String? searchError;
  final bool isSearchActive;

  // Filters
  final String? selectedSubjectId;

  const ExploreState({
    this.subjects = const [],
    this.isSubjectsLoading = false,
    this.subjectsError,
    this.models = const [],
    this.isModelsLoading = false,
    this.modelsError,
    this.hasMoreModels = true,
    this.lastModelId,
    this.featuredModels = const [],
    this.isFeaturedLoading = false,
    this.selectedModel,
    this.isSelectedModelLoading = false,
    this.selectedModelError,
    this.modelLessons = const [],
    this.isLessonsLoading = false,
    this.lessonsError,
    this.searchQuery = '',
    this.searchResults,
    this.isSearching = false,
    this.searchError,
    this.isSearchActive = false,
    this.selectedSubjectId,
  });

  /// Initial state
  factory ExploreState.initial() => const ExploreState();

  /// Check if any loading is in progress
  bool get isAnyLoading =>
      isSubjectsLoading ||
      isModelsLoading ||
      isFeaturedLoading ||
      isSelectedModelLoading ||
      isSearching;

  /// Get selected subject
  SubjectEntity? get selectedSubject {
    if (selectedSubjectId == null) return null;
    try {
      return subjects.firstWhere((s) => s.id == selectedSubjectId);
    } catch (_) {
      return null;
    }
  }

  /// Get display models (search results or filtered models)
  List<ExploreModelEntity> get displayModels {
    if (isSearchActive && searchResults != null) {
      return searchResults!.models;
    }
    return models;
  }

  ExploreState copyWith({
    List<SubjectEntity>? subjects,
    bool? isSubjectsLoading,
    String? subjectsError,
    bool clearSubjectsError = false,
    List<ExploreModelEntity>? models,
    bool? isModelsLoading,
    String? modelsError,
    bool clearModelsError = false,
    bool? hasMoreModels,
    String? lastModelId,
    List<ExploreModelEntity>? featuredModels,
    bool? isFeaturedLoading,
    ExploreModelEntity? selectedModel,
    bool clearSelectedModel = false,
    bool? isSelectedModelLoading,
    String? selectedModelError,
    bool clearSelectedModelError = false,
    List<LessonEntity>? modelLessons,
    bool? isLessonsLoading,
    String? lessonsError,
    bool clearLessonsError = false,
    String? searchQuery,
    ExploreSearchResult? searchResults,
    bool clearSearchResults = false,
    bool? isSearching,
    String? searchError,
    bool clearSearchError = false,
    bool? isSearchActive,
    String? selectedSubjectId,
    bool clearSelectedSubject = false,
  }) {
    return ExploreState(
      subjects: subjects ?? this.subjects,
      isSubjectsLoading: isSubjectsLoading ?? this.isSubjectsLoading,
      subjectsError: clearSubjectsError
          ? null
          : (subjectsError ?? this.subjectsError),
      models: models ?? this.models,
      isModelsLoading: isModelsLoading ?? this.isModelsLoading,
      modelsError: clearModelsError ? null : (modelsError ?? this.modelsError),
      hasMoreModels: hasMoreModels ?? this.hasMoreModels,
      lastModelId: lastModelId ?? this.lastModelId,
      featuredModels: featuredModels ?? this.featuredModels,
      isFeaturedLoading: isFeaturedLoading ?? this.isFeaturedLoading,
      selectedModel: clearSelectedModel
          ? null
          : (selectedModel ?? this.selectedModel),
      isSelectedModelLoading:
          isSelectedModelLoading ?? this.isSelectedModelLoading,
      selectedModelError: clearSelectedModelError
          ? null
          : (selectedModelError ?? this.selectedModelError),
      modelLessons: modelLessons ?? this.modelLessons,
      isLessonsLoading: isLessonsLoading ?? this.isLessonsLoading,
      lessonsError: clearLessonsError
          ? null
          : (lessonsError ?? this.lessonsError),
      searchQuery: searchQuery ?? this.searchQuery,
      searchResults: clearSearchResults
          ? null
          : (searchResults ?? this.searchResults),
      isSearching: isSearching ?? this.isSearching,
      searchError: clearSearchError ? null : (searchError ?? this.searchError),
      isSearchActive: isSearchActive ?? this.isSearchActive,
      selectedSubjectId: clearSelectedSubject
          ? null
          : (selectedSubjectId ?? this.selectedSubjectId),
    );
  }

  @override
  List<Object?> get props => [
    subjects,
    isSubjectsLoading,
    subjectsError,
    models,
    isModelsLoading,
    modelsError,
    hasMoreModels,
    lastModelId,
    featuredModels,
    isFeaturedLoading,
    selectedModel,
    isSelectedModelLoading,
    selectedModelError,
    modelLessons,
    isLessonsLoading,
    lessonsError,
    searchQuery,
    searchResults,
    isSearching,
    searchError,
    isSearchActive,
    selectedSubjectId,
  ];
}
