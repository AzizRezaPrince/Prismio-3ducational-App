import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../di/injection_container.dart' as di;
import '../../../../navigation/app_router.dart';
import '../../../lessons/domain/entities/lesson_entity.dart';
import '../bloc/explore_bloc.dart';
import '../bloc/explore_event.dart';
import '../bloc/explore_state.dart';
import '../widgets/sketchfab_viewer.dart';

/// Model details screen with Sketchfab 3D viewer
class ExploreModelDetailScreen extends StatelessWidget {
  final String modelId;

  const ExploreModelDetailScreen({super.key, required this.modelId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ExploreBloc>(
      create: (_) =>
          di.sl<ExploreBloc>()..add(ExploreModelOpened(modelId: modelId)),
      child: const _ModelDetailContent(),
    );
  }
}

class _ModelDetailContent extends StatelessWidget {
  const _ModelDetailContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ExploreBloc, ExploreState>(
        buildWhen: (prev, curr) =>
            prev.selectedModel != curr.selectedModel ||
            prev.isSelectedModelLoading != curr.isSelectedModelLoading ||
            prev.selectedModelError != curr.selectedModelError,
        builder: (context, state) {
          if (state.isSelectedModelLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.selectedModelError != null) {
            return _buildErrorWidget(context, state.selectedModelError!);
          }

          final model = state.selectedModel;
          if (model == null) {
            return const Center(child: Text('Model not found'));
          }

          return CustomScrollView(
            slivers: [
              // Collapsing App Bar with 3D Viewer
              SliverAppBar(
                expandedHeight: MediaQuery.of(context).size.height * 0.45,
                pinned: true,
                stretch: true,
                backgroundColor: Colors.black,
                leading: _buildBackButton(context),
                actions: [
                  _buildShareButton(context, model.sketchfabPageUrl),
                  _buildOpenExternalButton(context, model.sketchfabPageUrl),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: SketchfabViewer(
                    modelUid: model.sketchfabUid,
                    autostart: true,
                    uiThemeDark: true,
                    showControls: true,
                    showInfo: false,
                  ),
                ),
              ),

              // Model info section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Subject badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          model.subjectName,
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Title
                      Text(
                        model.name,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),

                      // Author
                      if (model.authorName != null)
                        Row(
                          children: [
                            Icon(
                              Icons.person_outline,
                              size: 16,
                              color: AppColors.textSecondary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'By ${model.authorName}',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      const SizedBox(height: 16),

                      // Stats row
                      Row(
                        children: [
                          _buildStatItem(
                            context,
                            icon: Icons.visibility_outlined,
                            value: _formatCount(model.viewCount),
                            label: 'Views',
                          ),
                          const SizedBox(width: 24),
                          if (model.rating > 0)
                            _buildStatItem(
                              context,
                              icon: Icons.star,
                              iconColor: AppColors.tertiary,
                              value: model.rating.toStringAsFixed(1),
                              label: '${model.ratingCount} ratings',
                            ),
                          const SizedBox(width: 24),
                          _buildStatItem(
                            context,
                            icon: Icons.school_outlined,
                            value: '${model.lessonCount}',
                            label: 'Lessons',
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Description
                      Text(
                        'About',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        model.description,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Tags
                      if (model.tags.isNotEmpty) ...[
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: model.tags.map((tag) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceVariant,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text(
                                '#$tag',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(color: AppColors.textSecondary),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ],
                  ),
                ),
              ),

              // Linked lessons section
              if (model.hasLessons) ...[
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    child: Text(
                      'Related Lessons',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                _buildLessonsList(),
              ],

              // Bottom padding
              const SliverPadding(padding: EdgeInsets.only(bottom: 100)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: Colors.black45, shape: BoxShape.circle),
      child: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => context.pop(),
      ),
    );
  }

  Widget _buildShareButton(BuildContext context, String url) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(color: Colors.black45, shape: BoxShape.circle),
      child: IconButton(
        icon: const Icon(Icons.share, color: Colors.white),
        onPressed: () {
          // Share functionality
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Share: $url'),
              action: SnackBarAction(
                label: 'Copy',
                onPressed: () {
                  // Copy to clipboard
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildOpenExternalButton(BuildContext context, String url) {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: Colors.black45, shape: BoxShape.circle),
      child: IconButton(
        icon: const Icon(Icons.open_in_new, color: Colors.white),
        onPressed: () async {
          final uri = Uri.parse(url);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }
        },
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context, {
    required IconData icon,
    required String value,
    required String label,
    Color? iconColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: iconColor ?? AppColors.textSecondary),
            const SizedBox(width: 4),
            Text(
              value,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: AppColors.textTertiary),
        ),
      ],
    );
  }

  Widget _buildLessonsList() {
    return BlocBuilder<ExploreBloc, ExploreState>(
      buildWhen: (prev, curr) =>
          prev.modelLessons != curr.modelLessons ||
          prev.isLessonsLoading != curr.isLessonsLoading,
      builder: (context, state) {
        if (state.isLessonsLoading) {
          return const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            ),
          );
        }

        if (state.modelLessons.isEmpty) {
          return const SliverToBoxAdapter(child: SizedBox.shrink());
        }

        return SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final lesson = state.modelLessons[index];
            return _LessonListItem(
              lesson: lesson,
              onTap: () {
                context.push(
                  '${Routes.lessonDetail.replaceFirst(':id', lesson.id)}',
                );
              },
            );
          }, childCount: state.modelLessons.length),
        );
      },
    );
  }

  Widget _buildErrorWidget(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: AppColors.error),
            const SizedBox(height: 16),
            Text(
              'Failed to load model',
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
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    }
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }
}

/// Lesson list item for model details
class _LessonListItem extends StatelessWidget {
  final LessonEntity lesson;
  final VoidCallback? onTap;

  const _LessonListItem({required this.lesson, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.school_outlined, color: AppColors.primary),
              ),
              const SizedBox(width: 12),
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lesson.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 14,
                          color: AppColors.textTertiary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          lesson.formattedDuration,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: AppColors.textSecondary),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: _getDifficultyColor(
                              lesson.difficulty,
                            ).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            lesson.difficulty.toUpperCase(),
                            style: TextStyle(
                              color: _getDifficultyColor(lesson.difficulty),
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Arrow
              Icon(Icons.chevron_right, color: AppColors.textTertiary),
            ],
          ),
        ),
      ),
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'beginner':
        return AppColors.success;
      case 'intermediate':
        return AppColors.warning;
      case 'advanced':
        return AppColors.error;
      default:
        return AppColors.textSecondary;
    }
  }
}
