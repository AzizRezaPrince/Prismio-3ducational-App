import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../router/routes.dart';

class LearningPathListScreen extends StatefulWidget {
  const LearningPathListScreen({Key? key}) : super(key: key);

  @override
  State<LearningPathListScreen> createState() => _LearningPathListScreenState();
}

class _LearningPathListScreenState extends State<LearningPathListScreen> {
  late List<Map<String, dynamic>> learningPaths;

  @override
  void initState() {
    super.initState();
    _initializeLearningPaths();
  }

  void _initializeLearningPaths() {
    learningPaths = [
      {
        'id': '1',
        'title': '3D Modeling Fundamentals',
        'description': 'Learn the basics of 3D modeling from scratch',
        'lessons': 12,
        'quizzes': 4,
        'estimatedTime': '20 hours',
        'progress': 65,
        'difficulty': 'Beginner',
        'status': 'In Progress',
      },
      {
        'id': '2',
        'title': 'Advanced Rendering Techniques',
        'description': 'Master lighting, shadows, and rendering workflows',
        'lessons': 15,
        'quizzes': 5,
        'estimatedTime': '30 hours',
        'progress': 0,
        'difficulty': 'Advanced',
        'status': 'Not Started',
      },
      {
        'id': '3',
        'title': 'Complete 3D Game Asset Creation',
        'description': 'Create professional game-ready 3D assets',
        'lessons': 20,
        'quizzes': 6,
        'estimatedTime': '40 hours',
        'progress': 40,
        'difficulty': 'Intermediate',
        'status': 'In Progress',
      },
      {
        'id': '4',
        'title': 'VR Content Creation',
        'description': 'Build immersive VR experiences with 3D models',
        'lessons': 10,
        'quizzes': 3,
        'estimatedTime': '15 hours',
        'progress': 100,
        'difficulty': 'Advanced',
        'status': 'Completed',
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Learning Paths'),
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: learningPaths.length,
        itemBuilder: (context, index) {
          final path = learningPaths[index];
          return _buildPathCard(context, path);
        },
      ),
    );
  }

  Widget _buildPathCard(BuildContext context, Map<String, dynamic> path) {
    final statusColor = _getStatusColor(path['status']);
    
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          context.push(AppRoutes.learningPathDetail(path['id']));
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          path['title'],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          path['description'],
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: statusColor),
                    ),
                    child: Text(
                      path['status'],
                      style: TextStyle(
                        fontSize: 11,
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildPathInfo(Icons.school, '${path['lessons']} lessons'),
                  _buildPathInfo(Icons.quiz, '${path['quizzes']} quizzes'),
                  _buildPathInfo(Icons.schedule, path['estimatedTime']),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getDifficultyColor(path['difficulty']).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      path['difficulty'],
                      style: TextStyle(
                        fontSize: 11,
                        color: _getDifficultyColor(path['difficulty']),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: path['progress'] / 100,
                  minHeight: 6,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${path['progress']}% complete',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (path['status'] != 'Completed')
                    ElevatedButton(
                      onPressed: () {
                        context.push(AppRoutes.learningPathDetail(path['id']));
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                      ),
                      child: const Text('Continue', style: TextStyle(fontSize: 12)),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPathInfo(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, size: 18, color: Colors.grey[600]),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Completed':
        return Colors.green;
      case 'In Progress':
        return Colors.blue;
      case 'Not Started':
        return Colors.grey;
      default:
        return Colors.blue;
    }
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Beginner':
        return Colors.green;
      case 'Intermediate':
        return Colors.orange;
      case 'Advanced':
        return Colors.red;
      default:
        return Colors.blue;
    }
  }
}
