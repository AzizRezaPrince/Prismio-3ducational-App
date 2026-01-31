import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/extensions.dart';
import '../../domain/entities/quiz_entity.dart';
import '../bloc/quiz_bloc.dart';
import '../bloc/quiz_event.dart';
import '../bloc/quiz_state.dart';

/// Quiz taking screen
class QuizScreen extends StatelessWidget {
  final String quizId;

  const QuizScreen({super.key, required this.quizId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<QuizBloc, QuizState>(
      listener: (context, state) {
        if (state is QuizError) {
          context.showErrorSnackBar(state.message);
        }
        if (state is QuizCompleted) {
          // Navigate to results
        }
      },
      builder: (context, state) {
        if (state is QuizLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (state is QuizInProgress) {
          return _QuizInProgressView(state: state);
        }
        if (state is QuizCompleted) {
          return _QuizCompletedView(state: state);
        }
        return const Scaffold(body: Center(child: Text('Loading quiz...')));
      },
    );
  }
}

class _QuizInProgressView extends StatefulWidget {
  final QuizInProgress state;

  const _QuizInProgressView({required this.state});

  @override
  State<_QuizInProgressView> createState() => _QuizInProgressViewState();
}

class _QuizInProgressViewState extends State<_QuizInProgressView> {
  int? _selectedOption;

  @override
  void didUpdateWidget(covariant _QuizInProgressView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.state.currentQuestionIndex !=
        oldWidget.state.currentQuestionIndex) {
      _selectedOption = widget.state.currentAnswer;
    }
  }

  @override
  void initState() {
    super.initState();
    _selectedOption = widget.state.currentAnswer;
  }

  QuizQuestion get currentQuestion => widget.state.currentQuestion;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.state.quiz.title),
        actions: [
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              margin: const EdgeInsets.only(right: 16),
              decoration: BoxDecoration(
                color: widget.state.isTimeWarning
                    ? AppColors.error.withValues(alpha: 0.1)
                    : AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.timer,
                    size: 18,
                    color: widget.state.isTimeWarning
                        ? AppColors.error
                        : AppColors.primary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    widget.state.formattedTimeRemaining,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: widget.state.isTimeWarning
                          ? AppColors.error
                          : AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress bar
          LinearProgressIndicator(
            value: widget.state.progress,
            backgroundColor: AppColors.primary.withValues(alpha: 0.1),
          ),
          // Question content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Question number
                  Text(
                    'Question ${widget.state.currentQuestionIndex + 1} of ${widget.state.quiz.questions.length}',
                    style: context.textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Question text
                  Text(
                    currentQuestion.question,
                    style: context.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (currentQuestion.hint != null) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.info.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.info_outline,
                            size: 20,
                            color: AppColors.info,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              currentQuestion.hint!,
                              style: context.textTheme.bodySmall?.copyWith(
                                color: AppColors.info,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 32),
                  // Options
                  ...List.generate(
                    currentQuestion.options.length,
                    (index) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _OptionCard(
                        option: currentQuestion.options[index],
                        index: index,
                        isSelected: _selectedOption == index,
                        onTap: () {
                          setState(() {
                            _selectedOption = index;
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Bottom navigation
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  // Skip button
                  if (widget.state.currentQuestionIndex > 0)
                    OutlinedButton.icon(
                      onPressed: () {
                        context.read<QuizBloc>().add(
                          const QuizPreviousQuestion(),
                        );
                      },
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Previous'),
                    )
                  else
                    const SizedBox.shrink(),
                  const Spacer(),
                  // Next/Submit button
                  if (widget.state.isLastQuestion)
                    ElevatedButton.icon(
                      onPressed: _selectedOption != null
                          ? () {
                              context.read<QuizBloc>().add(
                                QuizQuestionAnswered(
                                  questionIndex:
                                      widget.state.currentQuestionIndex,
                                  selectedIndex: _selectedOption!,
                                ),
                              );
                              context.read<QuizBloc>().add(
                                const QuizSubmitted(),
                              );
                            }
                          : null,
                      icon: const Icon(Icons.check),
                      label: const Text('Submit'),
                    )
                  else
                    ElevatedButton.icon(
                      onPressed: _selectedOption != null
                          ? () {
                              context.read<QuizBloc>().add(
                                QuizQuestionAnswered(
                                  questionIndex:
                                      widget.state.currentQuestionIndex,
                                  selectedIndex: _selectedOption!,
                                ),
                              );
                              context.read<QuizBloc>().add(
                                const QuizNextQuestion(),
                              );
                            }
                          : null,
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('Next'),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  final String option;
  final int index;
  final bool isSelected;
  final VoidCallback onTap;

  const _OptionCard({
    required this.option,
    required this.index,
    required this.isSelected,
    required this.onTap,
  });

  String get optionLabel {
    return String.fromCharCode(65 + index); // A, B, C, D
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected ? AppColors.primary : Colors.grey.shade300,
          width: isSelected ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(12),
        color: isSelected
            ? AppColors.primary.withValues(alpha: 0.05)
            : Colors.transparent,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? AppColors.primary : Colors.grey.shade200,
                ),
                child: Center(
                  child: Text(
                    optionLabel,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.white : Colors.grey.shade600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  option,
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontWeight: isSelected ? FontWeight.w500 : null,
                  ),
                ),
              ),
              if (isSelected)
                const Icon(Icons.check_circle, color: AppColors.primary),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuizCompletedView extends StatelessWidget {
  final QuizCompleted state;

  const _QuizCompletedView({required this.state});

  @override
  Widget build(BuildContext context) {
    final isPassed = state.attempt.isPassed;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              // Result icon
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: (isPassed ? AppColors.success : AppColors.error)
                      .withValues(alpha: 0.1),
                ),
                child: Icon(
                  isPassed ? Icons.celebration : Icons.sentiment_dissatisfied,
                  size: 60,
                  color: isPassed ? AppColors.success : AppColors.error,
                ),
              ),
              const SizedBox(height: 32),
              // Result text
              Text(
                isPassed ? 'Congratulations!' : 'Keep Learning!',
                style: context.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                isPassed
                    ? 'You passed the quiz!'
                    : 'You need more practice on this topic.',
                style: context.textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              // Score card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      'Your Score',
                      style: context.textTheme.titleMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${state.attempt.scorePercentage.toStringAsFixed(0)}%',
                      style: context.textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isPassed ? AppColors.success : AppColors.error,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildScoreStat(
                          context,
                          Icons.check_circle,
                          AppColors.success,
                          '${state.attempt.score}',
                          'Correct',
                        ),
                        _buildScoreStat(
                          context,
                          Icons.cancel,
                          AppColors.error,
                          '${state.attempt.totalQuestions - state.attempt.score}',
                          'Incorrect',
                        ),
                        _buildScoreStat(
                          context,
                          Icons.access_time,
                          AppColors.info,
                          state.attempt.formattedTimeTaken,
                          'Time',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Spacer(),
              // Action buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        // View answers
                      },
                      child: const Text('Review Answers'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text('Done'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScoreStat(
    BuildContext context,
    IconData icon,
    Color color,
    String value,
    String label,
  ) {
    return Column(
      children: [
        Icon(icon, color: color),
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
