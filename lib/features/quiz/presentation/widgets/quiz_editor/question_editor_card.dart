import 'package:flutter/material.dart';
import '../../../domain/entities/quiz_entity.dart';

/// Question Editor Card widget
///
/// Provides inline editing for a single question including:
/// - Question text
/// - Options/choices
/// - Correct answer selection
/// - Explanation
class QuestionEditorCard extends StatefulWidget {
  final int questionIndex;
  final QuizQuestion question;
  final bool hasError;
  final ValueChanged<String> onQuestionTextChanged;
  final void Function(int optionIndex, String text) onOptionChanged;
  final ValueChanged<int> onCorrectAnswerChanged;
  final ValueChanged<String> onExplanationChanged;
  final VoidCallback onDelete;

  const QuestionEditorCard({
    super.key,
    required this.questionIndex,
    required this.question,
    this.hasError = false,
    required this.onQuestionTextChanged,
    required this.onOptionChanged,
    required this.onCorrectAnswerChanged,
    required this.onExplanationChanged,
    required this.onDelete,
  });

  @override
  State<QuestionEditorCard> createState() => _QuestionEditorCardState();
}

class _QuestionEditorCardState extends State<QuestionEditorCard> {
  late TextEditingController _questionController;
  late TextEditingController _explanationController;
  late List<TextEditingController> _optionControllers;
  bool _isExpanded = true;

  @override
  void initState() {
    super.initState();
    _questionController = TextEditingController(text: widget.question.question);
    _explanationController = TextEditingController(
      text: widget.question.explanation,
    );
    _optionControllers = widget.question.choices
        .map((choice) => TextEditingController(text: choice))
        .toList();
  }

  @override
  void didUpdateWidget(QuestionEditorCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Update controllers if question changed externally
    if (widget.question.question != oldWidget.question.question &&
        widget.question.question != _questionController.text) {
      _questionController.text = widget.question.question;
    }
    if (widget.question.explanation != oldWidget.question.explanation &&
        widget.question.explanation != _explanationController.text) {
      _explanationController.text = widget.question.explanation;
    }
    // Handle option changes
    if (widget.question.choices.length != _optionControllers.length) {
      _optionControllers = widget.question.choices
          .map((choice) => TextEditingController(text: choice))
          .toList();
    }
  }

  @override
  void dispose() {
    _questionController.dispose();
    _explanationController.dispose();
    for (final controller in _optionControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: widget.hasError ? Colors.red : Colors.transparent,
          width: widget.hasError ? 2 : 0,
        ),
      ),
      child: Column(
        children: [
          // Header
          InkWell(
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.vertical(
                  top: const Radius.circular(12),
                  bottom: _isExpanded ? Radius.zero : const Radius.circular(12),
                ),
              ),
              child: Row(
                children: [
                  // Drag handle
                  ReorderableDragStartListener(
                    index: widget.questionIndex,
                    child: const Icon(Icons.drag_handle),
                  ),
                  const SizedBox(width: 12),

                  // Question number
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: widget.hasError
                        ? Colors.red
                        : theme.colorScheme.primary,
                    child: Text(
                      '${widget.questionIndex + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Question preview
                  Expanded(
                    child: Text(
                      widget.question.question.isEmpty
                          ? 'New Question'
                          : widget.question.question,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: widget.question.question.isEmpty
                            ? theme.colorScheme.outline
                            : null,
                      ),
                    ),
                  ),

                  // Error indicator
                  if (widget.hasError)
                    const Padding(
                      padding: EdgeInsets.only(right: 8),
                      child: Icon(Icons.error, color: Colors.red, size: 20),
                    ),

                  // Delete button
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: widget.onDelete,
                    color: Colors.red,
                    tooltip: 'Delete Question',
                  ),

                  // Expand/collapse
                  Icon(_isExpanded ? Icons.expand_less : Icons.expand_more),
                ],
              ),
            ),
          ),

          // Expandable content
          if (_isExpanded)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Question text
                  TextField(
                    controller: _questionController,
                    decoration: const InputDecoration(
                      labelText: 'Question',
                      hintText: 'Enter your question',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                    onChanged: widget.onQuestionTextChanged,
                  ),

                  const SizedBox(height: 20),

                  // Options header
                  Row(
                    children: [
                      const Icon(Icons.list, size: 20),
                      const SizedBox(width: 8),
                      Text('Options', style: theme.textTheme.titleSmall),
                      const Spacer(),
                      Text(
                        'Select correct answer',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Options list
                  ...List.generate(widget.question.choices.length, (index) {
                    final isCorrect = index == widget.question.correctIndex;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          // Correct answer radio
                          Radio<int>(
                            value: index,
                            groupValue: widget.question.correctIndex,
                            onChanged: (value) {
                              if (value != null) {
                                widget.onCorrectAnswerChanged(value);
                              }
                            },
                            activeColor: Colors.green,
                          ),

                          // Option letter
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: isCorrect
                                  ? Colors.green
                                  : theme.colorScheme.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              String.fromCharCode(65 + index), // A, B, C, D
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: isCorrect ? Colors.white : null,
                              ),
                            ),
                          ),

                          const SizedBox(width: 12),

                          // Option text field
                          Expanded(
                            child: TextField(
                              controller: _optionControllers[index],
                              decoration: InputDecoration(
                                hintText:
                                    'Option ${String.fromCharCode(65 + index)}',
                                border: const OutlineInputBorder(),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                                suffixIcon: isCorrect
                                    ? const Icon(
                                        Icons.check_circle,
                                        color: Colors.green,
                                      )
                                    : null,
                              ),
                              onChanged: (text) =>
                                  widget.onOptionChanged(index, text),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 16),

                  // Explanation
                  TextField(
                    controller: _explanationController,
                    decoration: const InputDecoration(
                      labelText: 'Explanation',
                      hintText: 'Why is this the correct answer?',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.lightbulb_outline),
                    ),
                    maxLines: 3,
                    onChanged: widget.onExplanationChanged,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
