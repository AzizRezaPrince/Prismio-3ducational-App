import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../router/routes.dart';

class QuizAttemptScreen extends StatefulWidget {
  const QuizAttemptScreen({required this.id, Key? key}) : super(key: key);

  final String id;

  @override
  State<QuizAttemptScreen> createState() => _QuizAttemptScreenState();
}

class _QuizAttemptScreenState extends State<QuizAttemptScreen> {
  int _currentQuestion = 0;
  final List<String> _answers = ['', '', '', '', '', '', '', '', '', ''];
  int _timeRemaining = 900; // 15 minutes in seconds

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'What is the primary goal of polygon optimization?',
      'options': [
        'To increase visual quality',
        'To reduce computational cost and improve performance',
        'To add more details to the model',
        'To change the model color',
      ],
      'correctAnswer': 1,
    },
    {
      'question': 'Which of the following is NOT a 3D modeling technique?',
      'options': [
        'Box modeling',
        'Sculpting',
        'Vector drawing',
        'Retopology',
      ],
      'correctAnswer': 2,
    },
    {
      'question': 'What does LOD stand for?',
      'options': [
        'Level of Detail',
        'Limit of Dimension',
        'Layer of Design',
        'Linear Object Density',
      ],
      'correctAnswer': 0,
    },
    {
      'question': 'Which is commonly used for character modeling?',
      'options': [
        'Blender',
        'Maya',
        'ZBrush',
        'All of the above',
      ],
      'correctAnswer': 3,
    },
    {
      'question': 'Normal maps are used primarily to:',
      'options': [
        'Add color to models',
        'Simulate surface detail without extra geometry',
        'Increase file size',
        'Create animations',
      ],
      'correctAnswer': 1,
    },
    {
      'question': 'What is texture atlasing?',
      'options': [
        'A technique for creating maps',
        'Combining multiple textures into one image',
        'A type of 3D software',
        'A rendering technique',
      ],
      'correctAnswer': 1,
    },
    {
      'question': 'Which file format is most commonly used for 3D models?',
      'options': [
        '.psd',
        '.obj',
        '.mp3',
        '.docx',
      ],
      'correctAnswer': 1,
    },
    {
      'question': 'What is rigging in 3D modeling?',
      'options': [
        'Painting the model',
        'Creating a skeleton for animation',
        'Adding textures',
        'Exporting the model',
      ],
      'correctAnswer': 1,
    },
    {
      'question': 'PBR stands for:',
      'options': [
        'Polygon Based Rendering',
        'Physically Based Rendering',
        'Procedural Based Rendering',
        'Pixel Based Rendering',
      ],
      'correctAnswer': 1,
    },
    {
      'question': 'What is the purpose of UV mapping?',
      'options': [
        'To create 3D shapes',
        'To unwrap 3D coordinates to 2D space for texturing',
        'To render images',
        'To add lighting',
      ],
      'correctAnswer': 1,
    },
  ];

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    Future.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() {
          if (_timeRemaining > 0) {
            _timeRemaining--;
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Quit Quiz?'),
            content:
                const Text('Are you sure? Your progress will not be saved.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Quit'),
              ),
            ],
          ),
        );
        return confirmed ?? false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Quiz Attempt'),
          elevation: 0,
          actions: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: Text(
                  '${_timeRemaining ~/ 60}:${(_timeRemaining % 60).toString().padLeft(2, '0')}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            // Progress Bar
            LinearProgressIndicator(
              value: (_currentQuestion + 1) / _questions.length,
              minHeight: 6,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Question ${_currentQuestion + 1} of ${_questions.length}',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _questions[_currentQuestion]['question'],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 24),
                    ..._buildOptions(),
                  ],
                ),
              ),
            ),
            // Navigation Buttons
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: Colors.grey[300]!),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton.icon(
                    onPressed: _currentQuestion > 0
                        ? () {
                            setState(() {
                              _currentQuestion--;
                            });
                          }
                        : null,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Previous'),
                  ),
                  if (_currentQuestion < _questions.length - 1)
                    ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          _currentQuestion++;
                        });
                      },
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('Next'),
                    )
                  else
                    ElevatedButton.icon(
                      onPressed: _submitQuiz,
                      icon: const Icon(Icons.check),
                      label: const Text('Submit Quiz'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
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

  List<Widget> _buildOptions() {
    final question = _questions[_currentQuestion];
    final options = question['options'] as List<String>;

    return options.asMap().entries.map((entry) {
      final index = entry.key;
      final option = entry.value;
      final isSelected = _answers[_currentQuestion] == option;

      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: GestureDetector(
          onTap: () {
            setState(() {
              _answers[_currentQuestion] = option;
            });
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(
                color: isSelected ? Colors.blue : Colors.grey[300]!,
                width: isSelected ? 2 : 1,
              ),
              borderRadius: BorderRadius.circular(8),
              color: isSelected ? Colors.blue[50] : Colors.white,
            ),
            child: Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? Colors.blue : Colors.grey[400]!,
                      width: 2,
                    ),
                    color: isSelected ? Colors.blue : Colors.transparent,
                  ),
                  child: isSelected
                      ? const Center(
                          child: Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 14,
                          ),
                        )
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    option,
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }).toList();
  }

  void _submitQuiz() {
    int correctCount = 0;
    for (int i = 0; i < _questions.length; i++) {
      if (_answers[i] ==
          _questions[i]['options'][_questions[i]['correctAnswer']]) {
        correctCount++;
      }
    }

    final score = ((correctCount / _questions.length) * 100).toInt();

    context.push(AppRoutes.quizResult(id, 'attempt_123'));
  }
}
