import 'package:flutter/material.dart';

/// Quiz Editor Header widget
///
/// Contains title, description, and time settings
class QuizEditorHeader extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final int timePerQuestion;
  final ValueChanged<String> onTitleChanged;
  final ValueChanged<String> onDescriptionChanged;
  final ValueChanged<int> onTimeChanged;

  const QuizEditorHeader({
    super.key,
    required this.titleController,
    required this.descriptionController,
    required this.timePerQuestion,
    required this.onTitleChanged,
    required this.onDescriptionChanged,
    required this.onTimeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quiz Details',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Title field
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Quiz Title',
                hintText: 'Enter quiz title',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.title),
              ),
              onChanged: onTitleChanged,
            ),

            const SizedBox(height: 16),

            // Description field
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description (optional)',
                hintText: 'Enter quiz description',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
              ),
              maxLines: 2,
              onChanged: onDescriptionChanged,
            ),

            const SizedBox(height: 16),

            // Time per question
            Row(
              children: [
                const Icon(Icons.timer, size: 20),
                const SizedBox(width: 8),
                const Text('Time per question:'),
                const SizedBox(width: 16),
                DropdownButton<int>(
                  value: timePerQuestion,
                  items: const [
                    DropdownMenuItem(value: 15, child: Text('15 seconds')),
                    DropdownMenuItem(value: 30, child: Text('30 seconds')),
                    DropdownMenuItem(value: 45, child: Text('45 seconds')),
                    DropdownMenuItem(value: 60, child: Text('1 minute')),
                    DropdownMenuItem(value: 90, child: Text('1.5 minutes')),
                    DropdownMenuItem(value: 120, child: Text('2 minutes')),
                  ],
                  onChanged: (value) {
                    if (value != null) onTimeChanged(value);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
