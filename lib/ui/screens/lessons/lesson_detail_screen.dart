import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../router/routes.dart';

class LessonDetailScreen extends StatefulWidget {
  const LessonDetailScreen({required this.id, Key? key}) : super(key: key);

  final String id;

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen> {
  int _currentSection = 0;
  bool _completed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lesson'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Video Player Area
            Container(
              width: double.infinity,
              height: 200,
              color: Colors.black,
              child: const Center(
                child: Icon(
                  Icons.play_circle_outline,
                  color: Colors.white,
                  size: 64,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Lesson Title
                  const Text(
                    'Introduction to 3D Modeling',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: LinearProgressIndicator(
                          value: 0.65,
                          minHeight: 6,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text('65%', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Section Navigation
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(
                        4,
                        (index) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text('Section ${index + 1}'),
                            selected: _currentSection == index,
                            onSelected: (selected) {
                              setState(() {
                                _currentSection = index;
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Content
                  const Text(
                    'Lesson Overview',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'This lesson covers the fundamental concepts of 3D modeling, including vertices, edges, faces, and how they combine to create 3D objects. You will learn the basic tools and workflows used in professional 3D modeling software.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Resources
                  const Text(
                    'Resources',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildResourceTile('Lesson Slides', Icons.presentation),
                  const SizedBox(height: 8),
                  _buildResourceTile('Project Files', Icons.folder),
                  const SizedBox(height: 8),
                  _buildResourceTile('Reference Guide', Icons.book),
                  const SizedBox(height: 24),
                  // Completion Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          _completed = !_completed;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              _completed
                                  ? 'Lesson marked as complete!'
                                  : 'Lesson marked as incomplete!',
                            ),
                          ),
                        );
                      },
                      icon: Icon(_completed ? Icons.check : Icons.play_arrow),
                      label: Text(_completed
                          ? 'Mark as Incomplete'
                          : 'Mark as Complete'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor:
                            _completed ? Colors.green : Colors.blue,
                      ),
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

  Widget _buildResourceTile(String title, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.blue),
          const SizedBox(width: 12),
          Expanded(
            child: Text(title),
          ),
          const Icon(Icons.download, size: 18),
        ],
      ),
    );
  }
}
