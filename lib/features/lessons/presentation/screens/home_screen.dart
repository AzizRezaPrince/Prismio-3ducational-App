import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/utils/helpers.dart';
import '../../../../navigation/app_router.dart';
import '../../../home/presentation/bloc/home_bloc.dart';
import '../../../home/presentation/bloc/home_event.dart';
import '../../../home/presentation/widgets/home_app_bar.dart';
import '../../../home/presentation/widgets/home_sections.dart';
import '../../../home/presentation/widgets/home_sections_extended.dart';
import '../../domain/entities/lesson_entity.dart';
import '../bloc/lessons_bloc.dart';
import '../bloc/lessons_event.dart';
import '../bloc/lessons_state.dart';
import '../widgets/lesson_card.dart';
import '../widgets/category_chip.dart';
import '../widgets/lesson_upload_dialog.dart';

/// Home screen with lessons
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    // Load lessons data
    context.read<LessonsBloc>()
      ..add(const LessonsFeaturedLoadRequested())
      ..add(const LessonsCategoriesLoadRequested())
      ..add(const LessonsLoadRequested());

    // Load home sections data
    context.read<HomeBloc>().add(const HomeLoadRequested());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (ctx) => LessonUploadDialog(
              onUpload: (lessonData) {
                // Handle lesson upload here
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Lesson "${lessonData['title']}" uploaded successfully!',
                    ),
                  ),
                );
              },
            ),
          );
        },
        tooltip: 'Upload Lesson',
        child: const Icon(Icons.add),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          _loadData();
        },
        child: CustomScrollView(
          slivers: [
            // Professional App bar
            SliverHomeAppBar(
              title: 'Explore Lessons',
              onSearchTap: () {
                // Navigate to search
              },
              onProfileTap: () {
                context.go(Routes.profile);
              },
              onNotificationTap: () {
                // Navigate to notifications
              },
            ),
            // Online Classroom quick access
            SliverToBoxAdapter(
              child: OnlineClassroomSection(
                onTap: () => context.push(Routes.classList),
              ),
            ),
            // Continue Learning section
            SliverToBoxAdapter(
              child: ContinueLearningSection(
                onTap: () {
                  // Navigate to continue learning lesson
                },
                onResumeTap: () {
                  // Navigate to continue lesson
                  final homeState = context.read<HomeBloc>().state;
                  if (homeState.continueLearningLesson != null) {
                    context.push(
                      '/lessons/${homeState.continueLearningLesson!.id}',
                    );
                  }
                },
              ),
            ),
            // Featured lessons
            SliverToBoxAdapter(
              child: BlocBuilder<LessonsBloc, LessonsState>(
                buildWhen: (previous, current) =>
                    current is LessonsFeaturedLoaded ||
                    current is LessonsLoading,
                builder: (context, state) {
                  if (state is LessonsFeaturedLoaded &&
                      state.lessons.isNotEmpty) {
                    return _buildFeaturedSection(state.lessons);
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
            // Categories
            SliverToBoxAdapter(
              child: BlocBuilder<LessonsBloc, LessonsState>(
                buildWhen: (previous, current) =>
                    current is LessonsCategoriesLoaded,
                builder: (context, state) {
                  if (state is LessonsCategoriesLoaded) {
                    return _buildCategoriesSection(state.categories);
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
            // Recommended Lessons section
            SliverToBoxAdapter(
              child: RecommendedLessonsSection(
                onLessonTap: (lesson) {
                  context.push('/lessons/${lesson.id}');
                },
              ),
            ),
            // Popular 3D Models section
            SliverToBoxAdapter(
              child: PopularModelsSection(
                onModelTap: (model) {
                  context.push('/explore/${model.id}');
                },
                onSeeAllTap: () {
                  context.push(Routes.explore);
                },
              ),
            ),
            // Quick Quiz section
            SliverToBoxAdapter(
              child: QuickQuizSection(
                onStartQuizTap: () {
                  final homeState = context.read<HomeBloc>().state;
                  if (homeState.quickQuiz != null) {
                    context.push('/quiz/${homeState.quickQuiz!.id}');
                  }
                },
              ),
            ),
            // Progress Snapshot section
            SliverToBoxAdapter(
              child: ProgressSnapshotSection(
                onTap: () {
                  context.push(Routes.profile);
                },
              ),
            ),
            // All lessons header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _selectedCategory ?? 'All Lessons',
                      style: context.textTheme.titleMedium,
                    ),
                    TextButton(
                      onPressed: () {
                        // View all
                      },
                      child: const Text('See All'),
                    ),
                  ],
                ),
              ),
            ),
            // Lessons list
            BlocBuilder<LessonsBloc, LessonsState>(
              buildWhen: (previous, current) =>
                  current is LessonsLoaded ||
                  current is LessonsLoading ||
                  current is LessonsError,
              builder: (context, state) {
                if (state is LessonsLoading) {
                  return const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                if (state is LessonsError) {
                  return SliverFillRemaining(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error_outline, size: 48),
                          const SizedBox(height: 16),
                          Text(state.message),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: _loadData,
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                if (state is LessonsLoaded) {
                  return _buildLessonsList(state.lessons);
                }
                return const SliverToBoxAdapter(child: SizedBox.shrink());
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedSection(List<LessonEntity> lessons) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          child: Text('Featured', style: context.textTheme.titleMedium),
        ),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: lessons.length,
            itemBuilder: (context, index) {
              final lesson = lessons[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: FeaturedLessonCard(lesson: lesson),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCategoriesSection(Map<String, int> categories) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
          child: Text('Categories', style: context.textTheme.titleMedium),
        ),
        SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: CategoryChip(
                  label: 'All',
                  count: categories.values.fold<int>(0, (a, b) => a + b),
                  isSelected: _selectedCategory == null,
                  onTap: () {
                    setState(() {
                      _selectedCategory = null;
                    });
                    context.read<LessonsBloc>().add(
                      const LessonsLoadRequested(refresh: true),
                    );
                  },
                ),
              ),
              ...categories.entries.map((entry) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: CategoryChip(
                    label: entry.key.capitalize,
                    count: entry.value,
                    isSelected: _selectedCategory == entry.key,
                    color: Helpers.getCategoryColor(entry.key),
                    onTap: () {
                      setState(() {
                        _selectedCategory = entry.key;
                      });
                      context.read<LessonsBloc>().add(
                        LessonsLoadRequested(
                          category: entry.key,
                          refresh: true,
                        ),
                      );
                    },
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLessonsList(List<LessonEntity> lessons) {
    if (lessons.isEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.school_outlined,
                size: 64,
                color: AppColors.textTertiary,
              ),
              const SizedBox(height: 16),
              Text(
                'No lessons found',
                style: context.textTheme.titleMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Check back later for new content',
                style: context.textTheme.bodyMedium?.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate((context, index) {
          final lesson = lessons[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: LessonCard(
              lesson: lesson,
              onTap: () {
                context.push('/lessons/${lesson.id}');
              },
            ),
          );
        }, childCount: lessons.length),
      ),
    );
  }
}

/// Featured lesson card widget
class FeaturedLessonCard extends StatelessWidget {
  final LessonEntity lesson;
  final VoidCallback? onTap;

  const FeaturedLessonCard({super.key, required this.lesson, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => context.push('/lessons/${lesson.id}'),
      child: Container(
        width: 280,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Background image or fallback gradient
              if (lesson.thumbnailUrl != null &&
                  lesson.thumbnailUrl!.isNotEmpty)
                Positioned.fill(
                  child: Image.network(
                    lesson.thumbnailUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return _buildFallbackBg();
                    },
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return _buildFallbackBg();
                    },
                  ),
                )
              else
                Positioned.fill(child: _buildFallbackBg()),

              // Overlay gradient
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.7),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              // AR icon
              Positioned(
                right: -20,
                bottom: -20,
                child: Icon(
                  Icons.view_in_ar,
                  size: 120,
                  color: Colors.white.withValues(alpha: 0.2),
                ),
              ),

              // Content
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          lesson.category.capitalize,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        lesson.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.access_time,
                            size: 14,
                            color: Colors.white70,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            lesson.formattedDuration,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(width: 12),
                          if (lesson.has3DModels) ...[
                            const Icon(
                              Icons.view_in_ar,
                              size: 14,
                              color: Colors.white70,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${lesson.modelIds.length} Models',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFallbackBg() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Helpers.getCategoryColor(lesson.category),
            Helpers.getCategoryColor(lesson.category).withValues(alpha: 0.7),
          ],
        ),
      ),
    );
  }
}
