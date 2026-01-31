import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/extensions.dart';
import '../../domain/entities/quiz_entity.dart';
import '../../data/models/quiz_model.dart';
import '../bloc/quiz_bloc.dart';
import '../bloc/quiz_event.dart';
import '../bloc/quiz_state.dart';

/// Quiz list screen
class QuizListScreen extends StatefulWidget {
  const QuizListScreen({super.key});

  @override
  State<QuizListScreen> createState() => _QuizListScreenState();
}

class _QuizListScreenState extends State<QuizListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _hasLoadedQuizzes = false;
  String? _currentGeneratingTopic;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_hasLoadedQuizzes) {
      _hasLoadedQuizzes = true;
      _loadQuizzes();
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _loadQuizzes() {
    context.read<QuizBloc>().add(const QuizListLoadRequested());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<QuizBloc, QuizState>(
      listener: (context, state) {
        if (state is QuizQuestionsGenerated) {
          // Questions generated successfully - create and save the quiz
          _createQuizFromGeneratedQuestions(state.questions, state.lessonId);
        } else if (state is QuizCreated) {
          // Quiz saved successfully - reload the list
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Quiz generated and saved successfully!'),
              backgroundColor: Colors.green,
            ),
          );
          _currentGeneratingTopic = null;
          _loadQuizzes();
        } else if (state is QuizError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: ${state.message}'),
              backgroundColor: Colors.red,
            ),
          );
          _currentGeneratingTopic = null;
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Quizzes'),
          bottom: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'Available'),
              Tab(text: 'History'),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: [_buildAvailableTab(), _buildHistoryTab()],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            _showGenerateQuizDialog();
          },
          icon: const Icon(Icons.auto_awesome),
          label: const Text('AI Quiz'),
        ),
      ),
    );
  }

  void _createQuizFromGeneratedQuestions(List<QuizQuestion> questions, String lessonId) {
    final topic = _currentGeneratingTopic ?? 'Generated Quiz';
    final quiz = QuizModel(
      id: '',
      lessonId: lessonId,
      title: 'Quiz: $topic',
      description: 'AI-generated quiz about $topic',
      questions: questions.map((q) => q is QuizQuestionModel ? q : QuizQuestionModel(
        id: q.id,
        question: q.question,
        choices: q.choices,
        correctIndex: q.correctIndex,
        explanation: q.explanation,
        difficulty: q.difficulty,
        hint: q.hint,
        imageUrl: q.imageUrl,
      )).toList(),
      status: QuizStatus.draft, // Create as draft first, can be published later
      createdByAI: true,
      createdBy: '', // Will be set by repository
      timePerQuestion: 30,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    context.read<QuizBloc>().add(QuizCreateRequested(quiz: quiz));
  }

  Widget _buildAvailableTab() {
    return BlocBuilder<QuizBloc, QuizState>(
      builder: (context, state) {
        if (state is QuizLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is QuizGenerating) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 24),
                Text(
                  'Generating quiz...',
                  style: context.textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'AI is creating questions for you',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          );
        }
        if (state is QuizError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48),
                const SizedBox(height: 16),
                Text(state.message),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _loadQuizzes,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }
        if (state is QuizListLoaded) {
          if (state.quizzes.isEmpty) {
            return _buildEmptyState();
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.quizzes.length,
            itemBuilder: (context, index) {
              final quiz = state.quizzes[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: QuizCard(
                  quiz: quiz,
                  onTap: () {
                    _showQuizDetails(quiz);
                  },
                ),
              );
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildHistoryTab() {
    return BlocBuilder<QuizBloc, QuizState>(
      builder: (context, state) {
        // For now, show placeholder
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.history, size: 64, color: AppColors.textTertiary),
              const SizedBox(height: 16),
              Text(
                'No quiz history',
                style: context.textTheme.titleMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Complete quizzes to see your history',
                style: context.textTheme.bodyMedium?.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.quiz_outlined, size: 64, color: AppColors.textTertiary),
          const SizedBox(height: 16),
          Text(
            'No quizzes available',
            style: context.textTheme.titleMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Generate a quiz with AI',
            style: context.textTheme.bodyMedium?.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _showGenerateQuizDialog,
            icon: const Icon(Icons.auto_awesome),
            label: const Text('Generate Quiz'),
          ),
        ],
      ),
    );
  }

  void _showGenerateQuizDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        String topic = '';
        int questionCount = 10;

        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Row(
                children: [
                  Icon(Icons.auto_awesome, color: AppColors.primary),
                  SizedBox(width: 8),
                  Text('AI Quiz Generator'),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    decoration: const InputDecoration(
                      labelText: 'Topic',
                      hintText: 'e.g., Binary Trees, Sorting Algorithms',
                    ),
                    onChanged: (value) => topic = value,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Text('Questions:'),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Slider(
                          value: questionCount.toDouble(),
                          min: 5,
                          max: 20,
                          divisions: 3,
                          label: questionCount.toString(),
                          onChanged: (value) {
                            setDialogState(() {
                              questionCount = value.toInt();
                            });
                          },
                        ),
                      ),
                      Text('$questionCount'),
                    ],
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                    if (topic.isNotEmpty) {
                      setState(() {
                        _currentGeneratingTopic = topic;
                      });
                      this.context.read<QuizBloc>().add(
                        QuizGenerateRequested(
                          lessonId: 'topic_$topic',
                          lessonContent: 'Generate a quiz about the following topic: $topic. Create comprehensive questions that test understanding of this subject.',
                          questionCount: questionCount,
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(this.context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter a topic'),
                          backgroundColor: Colors.orange,
                        ),
                      );
                    }
                  },
                  child: const Text('Generate'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showQuizDetails(QuizEntity quiz) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.quiz, color: AppColors.primary),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          quiz.title,
                          style: context.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (quiz.isAIGenerated)
                          Row(
                            children: [
                              Icon(
                                Icons.auto_awesome,
                                size: 14,
                                color: AppColors.tertiary,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'AI Generated',
                                style: context.textTheme.bodySmall?.copyWith(
                                  color: AppColors.tertiary,
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                quiz.description ?? 'No description available',
                style: context.textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildQuizStat(
                    Icons.help_outline,
                    '${quiz.questions.length}',
                    'Questions',
                  ),
                  _buildQuizStat(
                    Icons.access_time,
                    quiz.formattedTimeLimit,
                    'Time Limit',
                  ),
                  _buildQuizStat(
                    Icons.percent,
                    '${quiz.passingScore}%',
                    'Passing',
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        context.read<QuizBloc>().add(
                          QuizStarted(quizId: quiz.id),
                        );
                        // Navigate to quiz screen
                      },
                      child: const Text('Start Quiz'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildQuizStat(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary),
        const SizedBox(height: 4),
        Text(
          value,
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: context.textTheme.bodySmall?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

/// Quiz card widget
class QuizCard extends StatelessWidget {
  final QuizEntity quiz;
  final VoidCallback? onTap;

  const QuizCard({super.key, required this.quiz, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.quiz,
                  color: AppColors.primary,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            quiz.title,
                            style: context.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (quiz.isAIGenerated)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.tertiary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.auto_awesome,
                                  size: 12,
                                  color: AppColors.tertiary,
                                ),
                                const SizedBox(width: 2),
                                Text(
                                  'AI',
                                  style: TextStyle(
                                    color: AppColors.tertiary,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      quiz.description ?? '',
                      style: context.textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.help_outline,
                          size: 14,
                          color: AppColors.textTertiary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${quiz.questions.length} questions',
                          style: context.textTheme.bodySmall,
                        ),
                        const SizedBox(width: 16),
                        Icon(
                          Icons.access_time,
                          size: 14,
                          color: AppColors.textTertiary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          quiz.formattedTimeLimit,
                          style: context.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
