import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../di/injection_container.dart' as di;
import '../../../../navigation/app_router.dart';
import '../../../model_viewer/presentation/widgets/model_upload_widget.dart';
import '../bloc/explore_bloc.dart';
import '../bloc/explore_event.dart';
import '../bloc/explore_state.dart';
import '../widgets/explore_model_card.dart';
import '../widgets/subject_chip.dart';

/// Explore screen with subject-based browsing and 3D model discovery
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ExploreBloc>(
      create: (_) => di.sl<ExploreBloc>()
        ..add(const ExploreLoadSubjectsRequested())
        ..add(const ExploreLoadFeaturedModelsRequested())
        ..add(const ExploreLoadAllModelsRequested(refresh: true)),
      child: const _ExploreScreenContent(),
    );
  }
}

class _ExploreScreenContent extends StatefulWidget {
  const _ExploreScreenContent();

  @override
  State<_ExploreScreenContent> createState() => _ExploreScreenContentState();
}

class _ExploreScreenContentState extends State<_ExploreScreenContent> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<ExploreBloc>().add(const ExploreLoadMoreModelsRequested());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (ctx) => ModelUploadWidget(
              lessonId: 'new_lesson',
              onModelSelected: (modelPath, modelName) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Model "$modelName" added to lesson'),
                  ),
                );
                Navigator.pop(context);
              },
            ),
          );
        },
        tooltip: 'Upload Model',
        child: const Icon(Icons.add),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<ExploreBloc>().add(const ExploreRefreshRequested());
        },
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            // App Bar with search
            _buildAppBar(context),
            // Subject filters
            _buildSubjectFilters(),
            // Featured models section
            _buildFeaturedSection(),
            // All models grid header
            _buildModelsHeader(),
            // Models grid
            _buildModelsGrid(),
            // Loading indicator
            _buildLoadingIndicator(),
            // Bottom padding
            const SliverPadding(padding: EdgeInsets.only(bottom: 100)),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      floating: true,
      pinned: true,
      expandedHeight: 120,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      flexibleSpace: FlexibleSpaceBar(
        background: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Explore',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Discover 3D models and interactive lessons',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: _buildSearchBar(),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return BlocBuilder<ExploreBloc, ExploreState>(
      buildWhen: (prev, curr) =>
          prev.isSearchActive != curr.isSearchActive ||
          prev.isSearching != curr.isSearching,
      builder: (context, state) {
        return TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search subjects, models, lessons...',
            prefixIcon: Icon(Icons.search, color: AppColors.textTertiary),
            suffixIcon: state.isSearchActive
                ? IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      _searchController.clear();
                      context.read<ExploreBloc>().add(
                        const ExploreSearchCleared(),
                      );
                    },
                  )
                : null,
            filled: true,
            fillColor: AppColors.surfaceVariant,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
          onChanged: (value) {
            if (value.length >= 2) {
              context.read<ExploreBloc>().add(
                ExploreSearchRequested(query: value),
              );
            } else if (value.isEmpty) {
              context.read<ExploreBloc>().add(const ExploreSearchCleared());
            }
          },
        );
      },
    );
  }

  Widget _buildSubjectFilters() {
    return SliverToBoxAdapter(
      child: BlocBuilder<ExploreBloc, ExploreState>(
        buildWhen: (prev, curr) =>
            prev.subjects != curr.subjects ||
            prev.selectedSubjectId != curr.selectedSubjectId ||
            prev.isSubjectsLoading != curr.isSubjectsLoading,
        builder: (context, state) {
          if (state.isSubjectsLoading && state.subjects.isEmpty) {
            return const SizedBox(
              height: 44,
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            );
          }

          if (state.subjects.isEmpty) {
            return const SizedBox.shrink();
          }

          return Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 16),
            child: SubjectFilterList(
              subjects: state.subjects,
              selectedSubjectId: state.selectedSubjectId,
              onSubjectSelected: (subjectId) {
                context.read<ExploreBloc>().add(
                  ExploreSubjectSelected(subjectId: subjectId),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeaturedSection() {
    return BlocBuilder<ExploreBloc, ExploreState>(
      buildWhen: (prev, curr) =>
          prev.featuredModels != curr.featuredModels ||
          prev.isFeaturedLoading != curr.isFeaturedLoading ||
          prev.isSearchActive != curr.isSearchActive,
      builder: (context, state) {
        // Hide featured when searching
        if (state.isSearchActive) {
          return const SliverToBoxAdapter(child: SizedBox.shrink());
        }

        if (state.isFeaturedLoading && state.featuredModels.isEmpty) {
          return SliverToBoxAdapter(
            child: SizedBox(
              height: 200,
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            ),
          );
        }

        if (state.featuredModels.isEmpty) {
          return const SliverToBoxAdapter(child: SizedBox.shrink());
        }

        return SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Featured Models',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Show all featured
                      },
                      child: const Text('See All'),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: state.featuredModels.length,
                  itemBuilder: (context, index) {
                    final model = state.featuredModels[index];
                    return FeaturedModelCard(
                      model: model,
                      onTap: () {
                        context.push(
                          '${Routes.exploreModelDetail}/${model.id}',
                        );
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }

  Widget _buildModelsHeader() {
    return SliverToBoxAdapter(
      child: BlocBuilder<ExploreBloc, ExploreState>(
        buildWhen: (prev, curr) =>
            prev.selectedSubjectId != curr.selectedSubjectId ||
            prev.selectedSubject != curr.selectedSubject ||
            prev.isSearchActive != curr.isSearchActive ||
            prev.searchQuery != curr.searchQuery,
        builder: (context, state) {
          String title;
          if (state.isSearchActive) {
            title = 'Results for "${state.searchQuery}"';
          } else if (state.selectedSubject != null) {
            title = state.selectedSubject!.name;
          } else {
            title = 'All Models';
          }

          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (state.displayModels.isNotEmpty)
                  Text(
                    '${state.displayModels.length} models',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildModelsGrid() {
    return BlocBuilder<ExploreBloc, ExploreState>(
      buildWhen: (prev, curr) =>
          prev.displayModels != curr.displayModels ||
          prev.isModelsLoading != curr.isModelsLoading ||
          prev.modelsError != curr.modelsError,
      builder: (context, state) {
        if (state.isModelsLoading && state.displayModels.isEmpty) {
          return SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (state.modelsError != null && state.displayModels.isEmpty) {
          return SliverFillRemaining(
            child: _buildErrorWidget(state.modelsError!),
          );
        }

        if (state.displayModels.isEmpty) {
          return SliverFillRemaining(child: _buildEmptyWidget());
        }

        return SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.75,
            ),
            delegate: SliverChildBuilderDelegate((context, index) {
              final model = state.displayModels[index];
              return ExploreModelCard(
                model: model,
                showSubject: state.selectedSubjectId == null,
                onTap: () {
                  context.push('${Routes.exploreModelDetail}/${model.id}');
                },
              );
            }, childCount: state.displayModels.length),
          ),
        );
      },
    );
  }

  Widget _buildLoadingIndicator() {
    return BlocBuilder<ExploreBloc, ExploreState>(
      buildWhen: (prev, curr) =>
          prev.isModelsLoading != curr.isModelsLoading ||
          prev.hasMoreModels != curr.hasMoreModels,
      builder: (context, state) {
        if (state.isModelsLoading && state.displayModels.isNotEmpty) {
          return const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            ),
          );
        }

        if (!state.hasMoreModels && state.displayModels.isNotEmpty) {
          return SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: Text(
                  'No more models',
                  style: TextStyle(color: AppColors.textTertiary),
                ),
              ),
            ),
          );
        }

        return const SliverToBoxAdapter(child: SizedBox.shrink());
      },
    );
  }

  Widget _buildErrorWidget(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: AppColors.error),
            const SizedBox(height: 16),
            Text(
              'Something went wrong',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                context.read<ExploreBloc>().add(
                  const ExploreRefreshRequested(),
                );
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyWidget() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.view_in_ar_outlined,
              size: 64,
              color: AppColors.textTertiary,
            ),
            const SizedBox(height: 16),
            Text(
              'No models found',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Try a different search or filter',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
