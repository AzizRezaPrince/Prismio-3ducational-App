import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../router/routes.dart';

class QuizListScreen extends StatefulWidget {
  const QuizListScreen({Key? key}) : super(key: key);

  @override
  State<QuizListScreen> createState() => _QuizListScreenState();
}

class _QuizListScreenState extends State<QuizListScreen> {
  late List<Map<String, dynamic>> quizzes;
  String _sortBy = 'difficulty';

  @override
  void initState() {
    super.initState();
    _initializeQuizzes();
  }

  void _initializeQuizzes() {
    quizzes = [
      {
        'id': '1',
        'title': '3D Modeling Basics Quiz',
        'difficulty': 'Easy',
        'questions': 10,
        'duration': '15 min',
        'bestScore': 85,
        'attempts': 2,
      },
      {
        'id': '2',
        'title': 'Advanced Lighting Challenge',
        'difficulty': 'Hard',
        'questions': 20,
        'duration': '30 min',
        'bestScore': null,
        'attempts': 0,
      },
      {
        'id': '3',
        'title': 'Material Creation Fundamentals',
        'difficulty': 'Medium',
        'questions': 15,
        'duration': '20 min',
        'bestScore': 72,
        'attempts': 1,
      },
      {
        'id': '4',
        'title': 'Texture Mapping Mastery',
        'difficulty': 'Medium',
        'questions': 12,
        'duration': '18 min',
        'bestScore': 90,
        'attempts': 3,
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quizzes'),
        elevation: 0,
        actions: [
          PopupMenuButton(
            onSelected: (value) {
              setState(() {
                _sortBy = value;
              });
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'difficulty',
                child: Text('Sort by Difficulty'),
              ),
              const PopupMenuItem(
                value: 'recent',
                child: Text('Sort by Recent'),
              ),
              const PopupMenuItem(
                value: 'score',
                child: Text('Sort by Score'),
              ),
            ],
          ),
        ],
      ),
      body: _buildQuizzesList(),
    );
  }

  Widget _buildQuizzesList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: quizzes.length,
      itemBuilder: (context, index) {
        final quiz = quizzes[index];
        return _buildQuizCard(context, quiz);
      },
    );
  }

  Widget _buildQuizCard(BuildContext context, Map<String, dynamic> quiz) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          context.push(AppRoutes.quizDetail(quiz['id']));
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
                    child: Text(
                      quiz['title'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getDifficultyColor(quiz['difficulty']),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      quiz['difficulty'],
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white,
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
                  _buildQuizInfo(Icons.help, '${quiz['questions']} questions'),
                  _buildQuizInfo(Icons.schedule, quiz['duration']),
                  _buildQuizInfo(Icons.repeat, '${quiz['attempts']} attempts'),
                ],
              ),
              const SizedBox(height: 12),
              if (quiz['bestScore'] != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Best Score: ${quiz['bestScore']}%',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          context.push(AppRoutes.quizAttempt(quiz['id']));
                        },
                        icon: const Icon(Icons.play_arrow, size: 18),
                        label: const Text('Retake'),
                      ),
                    ],
                  ),
                )
              else
                ElevatedButton.icon(
                  onPressed: () {
                    context.push(AppRoutes.quizAttempt(quiz['id']));
                  },
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Start Quiz'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuizInfo(IconData icon, String label) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, size: 20, color: Colors.grey[600]),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Easy':
        return Colors.green;
      case 'Medium':
        return Colors.orange;
      case 'Hard':
        return Colors.red;
      default:
        return Colors.blue;
    }
  }
}
