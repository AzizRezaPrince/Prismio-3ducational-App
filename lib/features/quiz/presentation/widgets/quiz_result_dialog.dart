import 'package:flutter/material.dart';
import '../../domain/entities/quiz_entity.dart';

/// Dialog showing quiz results after submission
class QuizResultDialog extends StatelessWidget {
  final QuizAttemptEntity attempt;
  final int totalQuestions;
  final VoidCallback onClose;

  const QuizResultDialog({
    Key? key,
    required this.attempt,
    required this.totalQuestions,
    required this.onClose,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final percentage = attempt.scorePercentage;
    final isPassed = attempt.passed;
    final resultColor = isPassed ? Colors.green : Colors.red;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Result icon and status
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: resultColor.withOpacity(0.1),
                ),
                child: Center(
                  child: Icon(
                    isPassed ? Icons.check_circle : Icons.cancel,
                    size: 48,
                    color: resultColor,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Result title
              Text(
                isPassed ? 'Congratulations!' : 'Quiz Complete',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),

              // Pass/Fail message
              Text(
                isPassed
                    ? 'You passed the quiz!'
                    : 'Keep practicing to improve!',
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              // Score display
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: resultColor.withOpacity(0.05),
                  border: Border.all(color: resultColor.withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _ScoreItem(
                          label: 'Score',
                          value: '${attempt.score}/${totalQuestions}',
                        ),
                        _ScoreItem(
                          label: 'Percentage',
                          value: '${percentage.toStringAsFixed(1)}%',
                        ),
                        _ScoreItem(
                          label: 'Time',
                          value: attempt.formattedTimeTaken,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: percentage / 100,
                        minHeight: 8,
                        backgroundColor: Colors.grey.shade300,
                        valueColor: AlwaysStoppedAnimation<Color>(resultColor),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Summary
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Summary',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _SummaryRow(
                      icon: Icons.check_circle,
                      label: 'Correct Answers',
                      value: attempt.correctCount.toString(),
                      color: Colors.green,
                    ),
                    const SizedBox(height: 8),
                    _SummaryRow(
                      icon: Icons.cancel,
                      label: 'Incorrect Answers',
                      value: attempt.incorrectCount.toString(),
                      color: Colors.red,
                    ),
                    const SizedBox(height: 8),
                    _SummaryRow(
                      icon: Icons.timer,
                      label: 'Time Taken',
                      value: attempt.formattedTimeTaken,
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Passing threshold info
              if (!isPassed)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    border: Border.all(color: Colors.orange.shade200),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 20,
                        color: Colors.orange.shade700,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Passing score: 70%',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.orange.shade700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 24),

              // Close button
              ElevatedButton(
                onPressed: onClose,
                style: ElevatedButton.styleFrom(
                  backgroundColor: resultColor,
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 32,
                  ),
                ),
                child: const Text(
                  'Continue',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Score display item
class _ScoreItem extends StatelessWidget {
  final String label;
  final String value;

  const _ScoreItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
      ],
    );
  }
}

/// Summary row for results
class _SummaryRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _SummaryRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 12),
        Expanded(child: Text(label, style: const TextStyle(fontSize: 14))),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
