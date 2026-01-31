import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/explore_repository.dart';
import 'explore_event.dart';
import 'explore_state.dart';

/// ExploreBloc handles all explore feature state management
class ExploreBloc extends Bloc<ExploreEvent, ExploreState> {
  final ExploreRepository _exploreRepository;
  static const int _pageSize = 20;

  ExploreBloc({required ExploreRepository exploreRepository})
    : _exploreRepository = exploreRepository,
      super(ExploreState.initial()) {
    // Register event handlers
    on<ExploreLoadSubjectsRequested>(_onLoadSubjectsRequested);
    on<ExploreLoadModelsBySubjectRequested>(_onLoadModelsBySubjectRequested);
    on<ExploreLoadAllModelsRequested>(_onLoadAllModelsRequested);
    on<ExploreLoadFeaturedModelsRequested>(_onLoadFeaturedModelsRequested);
    on<ExploreSearchRequested>(_onSearchRequested);
    on<ExploreSearchCleared>(_onSearchCleared);
    on<ExploreModelOpened>(_onModelOpened);
    on<ExploreLoadModelLessonsRequested>(_onLoadModelLessonsRequested);
    on<ExploreSubjectSelected>(_onSubjectSelected);
    on<ExploreLoadMoreModelsRequested>(_onLoadMoreModelsRequested);
    on<ExploreRefreshRequested>(_onRefreshRequested);
  }

  /// Load all subjects
  Future<void> _onLoadSubjectsRequested(
    ExploreLoadSubjectsRequested event,
    Emitter<ExploreState> emit,
  ) async {
    emit(state.copyWith(isSubjectsLoading: true, clearSubjectsError: true));

    final result = await _exploreRepository.getSubjects();

    result.fold(
      (failure) => emit(
        state.copyWith(
          isSubjectsLoading: false,
          subjectsError: failure.message,
        ),
      ),
      (subjects) =>
          emit(state.copyWith(isSubjectsLoading: false, subjects: subjects)),
    );
  }

  /// Load models by subject
  Future<void> _onLoadModelsBySubjectRequested(
    ExploreLoadModelsBySubjectRequested event,
    Emitter<ExploreState> emit,
  ) async {
    emit(
      state.copyWith(
        isModelsLoading: true,
        clearModelsError: true,
        selectedSubjectId: event.subjectId,
        models: event.refresh ? [] : state.models,
        lastModelId: event.refresh ? null : state.lastModelId,
      ),
    );

    final result = await _exploreRepository.getModelsBySubject(
      event.subjectId,
      limit: _pageSize,
      lastDocId: event.refresh ? null : state.lastModelId,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(isModelsLoading: false, modelsError: failure.message),
      ),
      (models) => emit(
        state.copyWith(
          isModelsLoading: false,
          models: event.refresh ? models : [...state.models, ...models],
          hasMoreModels: models.length >= _pageSize,
          lastModelId: models.isNotEmpty ? models.last.id : state.lastModelId,
        ),
      ),
    );
  }

  /// Load all models
  Future<void> _onLoadAllModelsRequested(
    ExploreLoadAllModelsRequested event,
    Emitter<ExploreState> emit,
  ) async {
    emit(
      state.copyWith(
        isModelsLoading: true,
        clearModelsError: true,
        clearSelectedSubject: true,
        models: event.refresh ? [] : state.models,
        lastModelId: event.refresh ? null : state.lastModelId,
      ),
    );

    final result = await _exploreRepository.getAllModels(
      limit: _pageSize,
      lastDocId: event.refresh ? null : state.lastModelId,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(isModelsLoading: false, modelsError: failure.message),
      ),
      (models) => emit(
        state.copyWith(
          isModelsLoading: false,
          models: event.refresh ? models : [...state.models, ...models],
          hasMoreModels: models.length >= _pageSize,
          lastModelId: models.isNotEmpty ? models.last.id : state.lastModelId,
        ),
      ),
    );
  }

  /// Load featured models
  Future<void> _onLoadFeaturedModelsRequested(
    ExploreLoadFeaturedModelsRequested event,
    Emitter<ExploreState> emit,
  ) async {
    emit(state.copyWith(isFeaturedLoading: true));

    final result = await _exploreRepository.getFeaturedModels(limit: 10);

    result.fold(
      (failure) => emit(state.copyWith(isFeaturedLoading: false)),
      (models) => emit(
        state.copyWith(isFeaturedLoading: false, featuredModels: models),
      ),
    );
  }

  /// Search across all content
  Future<void> _onSearchRequested(
    ExploreSearchRequested event,
    Emitter<ExploreState> emit,
  ) async {
    if (event.query.trim().isEmpty) {
      add(const ExploreSearchCleared());
      return;
    }

    emit(
      state.copyWith(
        isSearching: true,
        isSearchActive: true,
        searchQuery: event.query,
        clearSearchError: true,
      ),
    );

    final result = await _exploreRepository.search(event.query);

    result.fold(
      (failure) => emit(
        state.copyWith(isSearching: false, searchError: failure.message),
      ),
      (results) =>
          emit(state.copyWith(isSearching: false, searchResults: results)),
    );
  }

  /// Clear search
  Future<void> _onSearchCleared(
    ExploreSearchCleared event,
    Emitter<ExploreState> emit,
  ) async {
    emit(
      state.copyWith(
        isSearchActive: false,
        searchQuery: '',
        clearSearchResults: true,
        clearSearchError: true,
      ),
    );
  }

  /// Open model details
  Future<void> _onModelOpened(
    ExploreModelOpened event,
    Emitter<ExploreState> emit,
  ) async {
    emit(
      state.copyWith(
        isSelectedModelLoading: true,
        clearSelectedModel: true,
        clearSelectedModelError: true,
        modelLessons: [],
      ),
    );

    // Load model details
    final result = await _exploreRepository.getModelById(event.modelId);

    await result.fold(
      (failure) async => emit(
        state.copyWith(
          isSelectedModelLoading: false,
          selectedModelError: failure.message,
        ),
      ),
      (model) async {
        emit(
          state.copyWith(isSelectedModelLoading: false, selectedModel: model),
        );

        // Increment view count in background
        _exploreRepository.incrementModelViewCount(event.modelId);

        // Load linked lessons if any
        if (model.lessonIds.isNotEmpty) {
          add(ExploreLoadModelLessonsRequested(lessonIds: model.lessonIds));
        }
      },
    );
  }

  /// Load lessons for selected model
  Future<void> _onLoadModelLessonsRequested(
    ExploreLoadModelLessonsRequested event,
    Emitter<ExploreState> emit,
  ) async {
    emit(state.copyWith(isLessonsLoading: true, clearLessonsError: true));

    final result = await _exploreRepository.getLessonsByIds(event.lessonIds);

    result.fold(
      (failure) => emit(
        state.copyWith(isLessonsLoading: false, lessonsError: failure.message),
      ),
      (lessons) =>
          emit(state.copyWith(isLessonsLoading: false, modelLessons: lessons)),
    );
  }

  /// Handle subject selection
  Future<void> _onSubjectSelected(
    ExploreSubjectSelected event,
    Emitter<ExploreState> emit,
  ) async {
    if (event.subjectId == null) {
      add(const ExploreLoadAllModelsRequested(refresh: true));
    } else {
      add(
        ExploreLoadModelsBySubjectRequested(
          subjectId: event.subjectId!,
          refresh: true,
        ),
      );
    }
  }

  /// Load more models (pagination)
  Future<void> _onLoadMoreModelsRequested(
    ExploreLoadMoreModelsRequested event,
    Emitter<ExploreState> emit,
  ) async {
    if (state.isModelsLoading || !state.hasMoreModels) return;

    if (state.selectedSubjectId != null) {
      add(
        ExploreLoadModelsBySubjectRequested(
          subjectId: state.selectedSubjectId!,
        ),
      );
    } else {
      add(const ExploreLoadAllModelsRequested());
    }
  }

  /// Refresh all content
  Future<void> _onRefreshRequested(
    ExploreRefreshRequested event,
    Emitter<ExploreState> emit,
  ) async {
    add(const ExploreLoadSubjectsRequested());
    add(const ExploreLoadFeaturedModelsRequested());

    if (state.selectedSubjectId != null) {
      add(
        ExploreLoadModelsBySubjectRequested(
          subjectId: state.selectedSubjectId!,
          refresh: true,
        ),
      );
    } else {
      add(const ExploreLoadAllModelsRequested(refresh: true));
    }
  }
}
