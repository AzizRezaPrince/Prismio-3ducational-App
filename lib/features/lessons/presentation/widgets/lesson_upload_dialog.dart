import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import 'document_attachment_widget.dart';
import 'video_attachment_widget.dart';

/// Dialog for uploading new lessons
class LessonUploadDialog extends StatefulWidget {
  final Function(Map<String, dynamic>) onUpload;

  const LessonUploadDialog({
    Key? key,
    required this.onUpload,
  }) : super(key: key);

  @override
  State<LessonUploadDialog> createState() => _LessonUploadDialogState();
}

class _LessonUploadDialogState extends State<LessonUploadDialog> {
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _contentController;
  late TextEditingController _durationController;
  
  String? _selectedCategory;
  String _selectedDifficulty = 'intermediate';
  List<String> _selectedTags = [];
  bool _isPremium = false;
  bool _isLoading = false;

  final List<String> _categories = [
    'Networking',
    'Biology',
    'Chemistry',
    'Physics',
    'Mathematics',
    'History',
    'Geography',
    'Literature',
    'Technology',
    'Engineering',
  ];

  final List<String> _difficulties = ['beginner', 'intermediate', 'advanced'];
  final List<String> _availableTags = [
    'interactive',
    'video',
    'quiz',
    'animation',
    '3D-model',
    'audio',
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _descriptionController = TextEditingController();
    _contentController = TextEditingController();
    _durationController = TextEditingController(text: '10');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _contentController.dispose();
    _durationController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_titleController.text.isEmpty ||
        _descriptionController.text.isEmpty ||
        _contentController.text.isEmpty ||
        _selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required fields')),
      );
      return;
    }

    setState(() => _isLoading = true);

    final lessonData = {
      'title': _titleController.text,
      'description': _descriptionController.text,
      'content': _contentController.text,
      'category': _selectedCategory,
      'difficulty': _selectedDifficulty,
      'durationMinutes': int.tryParse(_durationController.text) ?? 10,
      'tags': _selectedTags,
      'isPremium': _isPremium,
    };

    widget.onUpload(lessonData);

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 600),
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Upload New Lesson',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Title
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: 'Lesson Title *',
                  hintText: 'Enter lesson title',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Description
              TextField(
                controller: _descriptionController,
                decoration: InputDecoration(
                  labelText: 'Description *',
                  hintText: 'Enter lesson description',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),

              // Content
              TextField(
                controller: _contentController,
                decoration: InputDecoration(
                  labelText: 'Content *',
                  hintText: 'Enter lesson content',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                maxLines: 4,
              ),
              const SizedBox(height: 16),

              // Category
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: InputDecoration(
                  labelText: 'Category *',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                items: _categories.map((cat) {
                  return DropdownMenuItem(
                    value: cat.toLowerCase(),
                    child: Text(cat),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => _selectedCategory = value);
                },
              ),
              const SizedBox(height: 16),

              // Difficulty
              DropdownButtonFormField<String>(
                value: _selectedDifficulty,
                decoration: InputDecoration(
                  labelText: 'Difficulty',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                items: _difficulties.map((diff) {
                  return DropdownMenuItem(
                    value: diff,
                    child: Text(diff.capitalize()),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedDifficulty = value);
                  }
                },
              ),
              const SizedBox(height: 16),

              // Duration
              TextField(
                controller: _durationController,
                decoration: InputDecoration(
                  labelText: 'Duration (minutes)',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),

              // Tags
              Text(
                'Tags',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: _availableTags.map((tag) {
                  final isSelected = _selectedTags.contains(tag);
                  return FilterChip(
                    label: Text(tag),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedTags.add(tag);
                        } else {
                          _selectedTags.remove(tag);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),

              // Premium toggle
              CheckboxListTile(
                title: const Text('Premium Lesson'),
                value: _isPremium,
                onChanged: (value) {
                  setState(() => _isPremium = value ?? false);
                },
              ),
              const SizedBox(height: 16),

              // Attachments section
              ExpansionTile(
                title: Row(
                  children: [
                    Icon(Icons.attachment, color: AppColors.primary),
                    const SizedBox(width: 12),
                    const Text('Add Lesson Materials & Videos (Optional)'),
                  ],
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        // Document attachments
                        DocumentAttachmentWidget(
                          lessonId: 'new_lesson',
                          onFileSelected: (filePath) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('File picker integration ready'),
                              ),
                            );
                          },
                          onFileDeleted: (attachmentId) {
                            setState(() {});
                          },
                        ),
                        const SizedBox(height: 16),
                        Divider(color: Colors.grey.shade300),
                        const SizedBox(height: 16),
                        // Video attachments
                        VideoAttachmentWidget(
                          lessonId: 'new_lesson',
                          onVideoSelected: (videoPath) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Video upload integration ready'),
                              ),
                            );
                          },
                          onVideoDeleted: (videoId) {
                            setState(() {});
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: _isLoading ? null : _submitForm,
                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          )
                        : const Text('Upload Lesson'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

extension on String {
  String capitalize() {
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}
