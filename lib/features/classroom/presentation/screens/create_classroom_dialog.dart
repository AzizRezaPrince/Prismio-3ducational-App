import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/classroom_bloc.dart';
import '../bloc/classroom_event.dart';
import '../bloc/classroom_state.dart';

/// Dialog for creating a new classroom
class CreateClassroomDialog extends StatefulWidget {
  final String teacherId;
  final String teacherName;
  final String? teacherPhotoUrl;

  const CreateClassroomDialog({
    super.key,
    required this.teacherId,
    required this.teacherName,
    this.teacherPhotoUrl,
  });

  @override
  State<CreateClassroomDialog> createState() => _CreateClassroomDialogState();
}

class _CreateClassroomDialogState extends State<CreateClassroomDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _subjectController = TextEditingController();
  final _sectionController = TextEditingController();
  final _roomController = TextEditingController();

  String _selectedColor = '#1976D2'; // Default blue

  static const List<String> _colorOptions = [
    '#1976D2', // Blue
    '#388E3C', // Green
    '#7B1FA2', // Purple
    '#F57C00', // Orange
    '#D32F2F', // Red
    '#00796B', // Teal
    '#512DA8', // Deep Purple
    '#C2185B', // Pink
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _subjectController.dispose();
    _sectionController.dispose();
    _roomController.dispose();
    super.dispose();
  }

  void _createClass() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<ClassroomBloc>().add(
        ClassroomCreateRequested(
          title: _titleController.text.trim(),
          description: _descriptionController.text.trim(),
          subject: _subjectController.text.trim(),
          section: _sectionController.text.trim().isEmpty
              ? null
              : _sectionController.text.trim(),
          room: _roomController.text.trim().isEmpty
              ? null
              : _roomController.text.trim(),
          teacherId: widget.teacherId,
          teacherName: widget.teacherName,
          teacherPhotoUrl: widget.teacherPhotoUrl,
          themeColor: _selectedColor,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ClassroomBloc, ClassroomState>(
      listener: (context, state) {
        // If successfully created, close dialog
        if (state.successMessage != null &&
            state.successMessage!.contains('created')) {
          Navigator.of(context).pop();
        }
      },
      builder: (context, state) {
        final isLoading =
            state.loadingState == ClassroomLoadingState.creatingClassroom;

        return AlertDialog(
          title: const Text('Create Class'),
          content: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Class Name
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: 'Class Name *',
                      hintText: 'e.g., Physics 101',
                      border: OutlineInputBorder(),
                    ),
                    enabled: !isLoading,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a class name';
                      }
                      return null;
                    },
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 16),

                  // Subject
                  TextFormField(
                    controller: _subjectController,
                    decoration: const InputDecoration(
                      labelText: 'Subject *',
                      hintText: 'e.g., Physics',
                      border: OutlineInputBorder(),
                    ),
                    enabled: !isLoading,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a subject';
                      }
                      return null;
                    },
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 16),

                  // Description
                  TextFormField(
                    controller: _descriptionController,
                    decoration: const InputDecoration(
                      labelText: 'Description',
                      hintText: 'Brief description of the class',
                      border: OutlineInputBorder(),
                    ),
                    enabled: !isLoading,
                    maxLines: 3,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 16),

                  // Section and Room in a row
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _sectionController,
                          decoration: const InputDecoration(
                            labelText: 'Section',
                            hintText: 'e.g., A',
                            border: OutlineInputBorder(),
                          ),
                          enabled: !isLoading,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _roomController,
                          decoration: const InputDecoration(
                            labelText: 'Room',
                            hintText: 'e.g., 204',
                            border: OutlineInputBorder(),
                          ),
                          enabled: !isLoading,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Theme Color
                  Text(
                    'Theme Color',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _colorOptions.map((colorHex) {
                      final color = Color(
                        int.parse(colorHex.replaceFirst('#', '0xFF')),
                      );
                      final isSelected = _selectedColor == colorHex;
                      return InkWell(
                        onTap: isLoading
                            ? null
                            : () => setState(() => _selectedColor = colorHex),
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                            border: isSelected
                                ? Border.all(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                    width: 3,
                                  )
                                : null,
                          ),
                          child: isSelected
                              ? const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 20,
                                )
                              : null,
                        ),
                      );
                    }).toList(),
                  ),

                  if (state.hasError) ...[
                    const SizedBox(height: 16),
                    Text(
                      state.errorMessage!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: isLoading ? null : () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: isLoading ? null : _createClass,
              child: isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Create'),
            ),
          ],
        );
      },
    );
  }
}
