import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

/// Widget for uploading 3D models to lessons
class ModelUploadWidget extends StatefulWidget {
  final String lessonId;
  final Function(String modelPath, String modelName) onModelSelected;
  final bool isLoading;

  const ModelUploadWidget({
    Key? key,
    required this.lessonId,
    required this.onModelSelected,
    this.isLoading = false,
  }) : super(key: key);

  @override
  State<ModelUploadWidget> createState() => _ModelUploadWidgetState();
}

class _ModelUploadWidgetState extends State<ModelUploadWidget> {
  late TextEditingController _modelNameController;
  String _selectedFormat = 'glb';
  String _selectedCategory = 'other';

  final List<String> _supportedFormats = ['glb', 'gltf', 'obj', 'fbx'];
  final List<String> _modelCategories = [
    'anatomy',
    'molecular',
    'mechanical',
    'architectural',
    'historical',
    'biological',
    'geological',
    'other',
  ];

  @override
  void initState() {
    super.initState();
    _modelNameController = TextEditingController();
  }

  @override
  void dispose() {
    _modelNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              'Add 3D Models to Lesson',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),

            // Model Name
            TextField(
              controller: _modelNameController,
              decoration: InputDecoration(
                labelText: 'Model Name',
                hintText: 'Enter model name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                prefixIcon: const Icon(Icons.view_in_ar),
              ),
            ),
            const SizedBox(height: 16),

            // Format Selection
            DropdownButtonFormField<String>(
              value: _selectedFormat,
              decoration: InputDecoration(
                labelText: 'Model Format',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              items: _supportedFormats.map((format) {
                return DropdownMenuItem(
                  value: format,
                  child: Text(format.toUpperCase()),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedFormat = value);
                }
              },
            ),
            const SizedBox(height: 16),

            // Category Selection
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              decoration: InputDecoration(
                labelText: 'Model Category',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              items: _modelCategories.map((cat) {
                return DropdownMenuItem(
                  value: cat,
                  child: Text(cat.capitalize()),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedCategory = value);
                }
              },
            ),
            const SizedBox(height: 24),

            // Upload Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: widget.isLoading
                        ? null
                        : () {
                            // File picker logic would go here
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('File picker to be implemented'),
                              ),
                            );
                          },
                    icon: const Icon(Icons.upload_file),
                    label: const Text('Select Model File'),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: widget.isLoading
                      ? null
                      : _modelNameController.text.isEmpty
                          ? null
                          : () {
                              // Handle model upload
                              widget.onModelSelected(
                                'model_path',
                                _modelNameController.text,
                              );
                            },
                  icon: widget.isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.check),
                  label: const Text('Add Model'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                  ),
                ),
              ],
            ),

            // Info text
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: AppColors.primary,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Supported formats: ${_supportedFormats.join(", ").toUpperCase()}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ],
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
