import 'package:equatable/equatable.dart';

/// Base class for all Explore events
abstract class ExploreEvent extends Equatable {
  const ExploreEvent();

  @override
  List<Object?> get props => [];
}

/// Load all subjects
class ExploreLoadSubjectsRequested extends ExploreEvent {
  const ExploreLoadSubjectsRequested();
}

/// Load models by subject
class ExploreLoadModelsBySubjectRequested extends ExploreEvent {
  final String subjectId;
  final bool refresh;

  const ExploreLoadModelsBySubjectRequested({
    required this.subjectId,
    this.refresh = false,
  });

  @override
  List<Object?> get props => [subjectId, refresh];
}

/// Load all models (no filter)
class ExploreLoadAllModelsRequested extends ExploreEvent {
  final bool refresh;

  const ExploreLoadAllModelsRequested({this.refresh = false});

  @override
  List<Object?> get props => [refresh];
}

/// Load featured models
class ExploreLoadFeaturedModelsRequested extends ExploreEvent {
  const ExploreLoadFeaturedModelsRequested();
}

/// Search across subjects, models, and lessons
class ExploreSearchRequested extends ExploreEvent {
  final String query;

  const ExploreSearchRequested({required this.query});

  @override
  List<Object?> get props => [query];
}

/// Clear search and show default content
class ExploreSearchCleared extends ExploreEvent {
  const ExploreSearchCleared();
}

/// Open model details
class ExploreModelOpened extends ExploreEvent {
  final String modelId;

  const ExploreModelOpened({required this.modelId});

  @override
  List<Object?> get props => [modelId];
}

/// Load lessons for a model
class ExploreLoadModelLessonsRequested extends ExploreEvent {
  final List<String> lessonIds;

  const ExploreLoadModelLessonsRequested({required this.lessonIds});

  @override
  List<Object?> get props => [lessonIds];
}

/// Change selected subject filter
class ExploreSubjectSelected extends ExploreEvent {
  final String? subjectId; // null means "All"

  const ExploreSubjectSelected({this.subjectId});

  @override
  List<Object?> get props => [subjectId];
}

/// Load more models (pagination)
class ExploreLoadMoreModelsRequested extends ExploreEvent {
  const ExploreLoadMoreModelsRequested();
}

/// Refresh explore content
class ExploreRefreshRequested extends ExploreEvent {
  const ExploreRefreshRequested();
}
