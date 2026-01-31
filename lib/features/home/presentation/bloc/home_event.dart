import 'package:equatable/equatable.dart';

/// Home page events
abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

/// Load all home sections
class HomeLoadRequested extends HomeEvent {
  const HomeLoadRequested();
}

/// Refresh home page
class HomeRefreshRequested extends HomeEvent {
  const HomeRefreshRequested();
}

/// Load continue learning section
class HomeContinueLearningLoadRequested extends HomeEvent {
  const HomeContinueLearningLoadRequested();
}

/// Load recommended lessons section
class HomeRecommendedLoadRequested extends HomeEvent {
  const HomeRecommendedLoadRequested();
}

/// Load popular 3D models section
class HomePopularModelsLoadRequested extends HomeEvent {
  const HomePopularModelsLoadRequested();
}

/// Load quick quiz section
class HomeQuickQuizLoadRequested extends HomeEvent {
  const HomeQuickQuizLoadRequested();
}

/// Load offline downloads section
class HomeOfflineDownloadsLoadRequested extends HomeEvent {
  const HomeOfflineDownloadsLoadRequested();
}

/// Load progress snapshot section
class HomeProgressLoadRequested extends HomeEvent {
  const HomeProgressLoadRequested();
}

/// Update connectivity status
class HomeConnectivityChanged extends HomeEvent {
  final bool isOnline;

  const HomeConnectivityChanged({required this.isOnline});

  @override
  List<Object?> get props => [isOnline];
}

/// Change bottom navigation tab
class HomeTabChanged extends HomeEvent {
  final int tabIndex;

  const HomeTabChanged({required this.tabIndex});

  @override
  List<Object?> get props => [tabIndex];
}
