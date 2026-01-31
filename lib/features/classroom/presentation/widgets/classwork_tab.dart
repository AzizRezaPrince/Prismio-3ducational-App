import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/classroom_entity.dart';

/// Classwork tab showing lessons, quizzes, assignments linked to the classroom
class ClassworkTab extends StatelessWidget {
  final String classroomId;
  final ClassroomEntity classroom;
  final bool isTeacher;

  const ClassworkTab({
    super.key,
    required this.classroomId,
    required this.classroom,
    required this.isTeacher,
  });

  @override
  Widget build(BuildContext context) {
    final hasLessons = classroom.lessonIds.isNotEmpty;
    final hasModels = classroom.modelIds.isNotEmpty;
    final hasQuizzes = classroom.quizIds.isNotEmpty;
    final hasAudioBooks = classroom.audioTextbookIds.isNotEmpty;
    final hasContent = hasLessons || hasModels || hasQuizzes || hasAudioBooks;

    if (!hasContent) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.assignment_outlined,
              size: 72,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 16),
            Text(
              'No classwork yet',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              isTeacher
                  ? 'Add lessons, quizzes, and 3D models to your class'
                  : 'Your teacher will add classwork soon',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.outline,
              ),
              textAlign: TextAlign.center,
            ),
            if (isTeacher) ...[
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () => _showAddContentDialog(context),
                icon: const Icon(Icons.add),
                label: const Text('Add Content'),
              ),
            ],
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Lessons Section
        if (hasLessons) ...[
          _buildSectionHeader(
            context,
            icon: Icons.book_outlined,
            title: 'Lessons',
            count: classroom.lessonIds.length,
            onViewAll: () => context.push('/lessons'),
          ),
          const SizedBox(height: 8),
          ...classroom.lessonIds.map(
            (id) => _buildContentTile(
              context,
              icon: Icons.book_outlined,
              color: Colors.orange,
              title: 'Lesson',
              subtitle: 'Lesson ID: $id',
              onTap: () => context.push('/lesson/$id'),
            ),
          ),
          const SizedBox(height: 24),
        ],

        // 3D Models Section
        if (hasModels) ...[
          _buildSectionHeader(
            context,
            icon: Icons.view_in_ar,
            title: '3D Models',
            count: classroom.modelIds.length,
            onViewAll: () => context.push('/explore'),
          ),
          const SizedBox(height: 8),
          ...classroom.modelIds.map(
            (id) => _buildContentTile(
              context,
              icon: Icons.view_in_ar,
              color: Colors.teal,
              title: '3D Model',
              subtitle: 'Model ID: $id',
              onTap: () => context.push('/ar-viewer/$id'),
            ),
          ),
          const SizedBox(height: 24),
        ],

        // Quizzes Section
        if (hasQuizzes) ...[
          _buildSectionHeader(
            context,
            icon: Icons.quiz_outlined,
            title: 'Quizzes',
            count: classroom.quizIds.length,
            onViewAll: () {},
          ),
          const SizedBox(height: 8),
          ...classroom.quizIds.map(
            (id) => _buildContentTile(
              context,
              icon: Icons.quiz_outlined,
              color: Colors.purple,
              title: 'Quiz',
              subtitle: 'Quiz ID: $id',
              onTap: () => context.push('/quiz/$id'),
            ),
          ),
          const SizedBox(height: 24),
        ],

        // Audio Textbooks Section
        if (hasAudioBooks) ...[
          _buildSectionHeader(
            context,
            icon: Icons.headphones_outlined,
            title: 'Audio Textbooks',
            count: classroom.audioTextbookIds.length,
            onViewAll: () {},
          ),
          const SizedBox(height: 8),
          ...classroom.audioTextbookIds.map(
            (id) => _buildContentTile(
              context,
              icon: Icons.headphones_outlined,
              color: Colors.blue,
              title: 'Audio Textbook',
              subtitle: 'Audio ID: $id',
              onTap: () {},
            ),
          ),
        ],

        // Add content button for teachers
        if (isTeacher) ...[
          const SizedBox(height: 32),
          OutlinedButton.icon(
            onPressed: () => _showAddContentDialog(context),
            icon: const Icon(Icons.add),
            label: const Text('Add More Content'),
          ),
        ],

        const SizedBox(height: 80),
      ],
    );
  }

  Widget _buildSectionHeader(
    BuildContext context, {
    required IconData icon,
    required String title,
    required int count,
    VoidCallback? onViewAll,
  }) {
    return Row(
      children: [
        Icon(icon, size: 24),
        const SizedBox(width: 12),
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text('$count', style: Theme.of(context).textTheme.bodySmall),
        ),
        const Spacer(),
        if (onViewAll != null)
          TextButton(onPressed: onViewAll, child: const Text('View All')),
      ],
    );
  }

  Widget _buildContentTile(
    BuildContext context, {
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(title),
        subtitle: Text(
          subtitle,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.outline,
          ),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  void _showAddContentDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Add Content',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.book_outlined, color: Colors.orange),
              title: const Text('Add Lesson'),
              subtitle: const Text('Link an existing lesson to this class'),
              onTap: () {
                Navigator.pop(sheetContext);
                // TODO: Show lesson picker
              },
            ),
            ListTile(
              leading: const Icon(Icons.view_in_ar, color: Colors.teal),
              title: const Text('Add 3D Model'),
              subtitle: const Text('Link a 3D model for AR viewing'),
              onTap: () {
                Navigator.pop(sheetContext);
                // TODO: Show model picker
              },
            ),
            ListTile(
              leading: const Icon(Icons.quiz_outlined, color: Colors.purple),
              title: const Text('Add Quiz'),
              subtitle: const Text('Link or create a quiz'),
              onTap: () {
                Navigator.pop(sheetContext);
                // TODO: Show quiz picker or navigate to create
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.assignment_outlined,
                color: Colors.indigo,
              ),
              title: const Text('Create Assignment'),
              subtitle: const Text('Create a new assignment'),
              onTap: () {
                Navigator.pop(sheetContext);
                context.push('/assignments');
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
