import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/quiz_entity.dart';
import '../../domain/repositories/quiz_repository.dart';
import '../bloc/quiz_editor/quiz_editor.dart';
import '../../../../di/injection_container.dart';
import '../widgets/quiz_editor/question_editor_card.dart';
import '../widgets/quiz_editor/quiz_editor_header.dart';
import '../widgets/quiz_editor/quiz_preview_dialog.dart';

/// Quiz Editor Screen for Admin/Teacher
///
/// Provides full quiz editing capabilities including:
/// - Edit quiz title and description
/// - Add, edit, delete, and reorder questions
/// - Change options and correct answers
/// - Preview as student
/// - Save as draft, submit for review, publish
class QuizEditorScreen extends StatelessWidget {
  final String? quizId; // null for new quiz
  final String? lessonId; // For generating new quiz from lesson
  final String? lessonTitle;
  final String? lessonContent;

  const QuizEditorScreen({
    super.key,
    this.quizId,
    this.lessonId,
    this.lessonTitle,
    this.lessonContent,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final bloc = QuizEditorBloc(
          quizRepository: sl<QuizRepository>(),
          userId: 'current_user_id', // TODO: Get from AuthBloc
          isAdmin: true, // TODO: Get from AuthBloc
          isTeacher: true, // TODO: Get from AuthBloc
        );

        // Load existing quiz or generate new one
        if (quizId != null) {
          bloc.add(QuizEditorLoadRequested(quizId: quizId!));
        } else if (lessonId != null && lessonContent != null) {
          bloc.add(
            QuizEditorGenerateFromLesson(
              lessonId: lessonId!,
              lessonTitle: lessonTitle ?? 'Untitled Lesson',
              lessonContent: lessonContent!,
            ),
          );
        }

        return bloc;
      },
      child: const _QuizEditorView(),
    );
  }
}

class _QuizEditorView extends StatefulWidget {
  const _QuizEditorView();

  @override
  State<_QuizEditorView> createState() => _QuizEditorViewState();
}

class _QuizEditorViewState extends State<_QuizEditorView> {
  final _scrollController = ScrollController();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _scrollController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<QuizEditorBloc, QuizEditorState>(
      listener: (context, state) {
        if (state is QuizEditorError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        } else if (state is QuizEditorSaved) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.green,
            ),
          );
        } else if (state is QuizEditorPublished) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Quiz published successfully!'),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.of(context).pop(state.quiz);
        } else if (state is QuizEditorDeleted) {
          Navigator.of(context).pop();
        } else if (state is QuizEditorLoaded) {
          // Update controllers when quiz is loaded
          if (_titleController.text != state.quiz.title) {
            _titleController.text = state.quiz.title;
          }
          if (_descriptionController.text != (state.quiz.description ?? '')) {
            _descriptionController.text = state.quiz.description ?? '';
          }
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: _buildAppBar(context, state),
          body: _buildBody(context, state),
          floatingActionButton: _buildFab(context, state),
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    QuizEditorState state,
  ) {
    final isLoaded = state is QuizEditorLoaded;
    final hasChanges = isLoaded && state.hasUnsavedChanges;
    final quiz = isLoaded ? state.quiz : null;

    return AppBar(
      title: Text(quiz?.title ?? 'Quiz Editor'),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => _handleBack(context, hasChanges),
      ),
      actions: [
        if (isLoaded) ...[
          // Preview button
          IconButton(
            icon: const Icon(Icons.preview),
            tooltip: 'Preview as Student',
            onPressed: () => _showPreview(context, state.quiz),
          ),
          // Status indicator
          _buildStatusChip(quiz!.status),
          const SizedBox(width: 8),
          // Save button
          if (hasChanges)
            TextButton.icon(
              onPressed: () => context.read<QuizEditorBloc>().add(
                const QuizEditorSaveAsDraft(),
              ),
              icon: const Icon(Icons.save),
              label: const Text('Save'),
            ),
          // More options
          PopupMenuButton<String>(
            onSelected: (value) => _handleMenuAction(context, value, state),
            itemBuilder: (context) => [
              if (quiz.status == QuizStatus.draft)
                const PopupMenuItem(
                  value: 'submit_review',
                  child: ListTile(
                    leading: Icon(Icons.send),
                    title: Text('Submit for Review'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              if (quiz.status == QuizStatus.review ||
                  quiz.status == QuizStatus.draft)
                const PopupMenuItem(
                  value: 'publish',
                  child: ListTile(
                    leading: Icon(Icons.publish, color: Colors.green),
                    title: Text('Publish'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              if (quiz.status == QuizStatus.published)
                const PopupMenuItem(
                  value: 'unpublish',
                  child: ListTile(
                    leading: Icon(Icons.unpublished, color: Colors.orange),
                    title: Text('Unpublish'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              const PopupMenuItem(
                value: 'duplicate',
                child: ListTile(
                  leading: Icon(Icons.copy),
                  title: Text('Duplicate'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'delete',
                child: ListTile(
                  leading: Icon(Icons.delete, color: Colors.red),
                  title: Text('Delete', style: TextStyle(color: Colors.red)),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildStatusChip(QuizStatus status) {
    Color color;
    switch (status) {
      case QuizStatus.draft:
        color = Colors.grey;
        break;
      case QuizStatus.review:
        color = Colors.orange;
        break;
      case QuizStatus.published:
        color = Colors.green;
        break;
      case QuizStatus.archived:
        color = Colors.brown;
        break;
    }

    return Chip(
      label: Text(
        status.displayName,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
      backgroundColor: color,
      padding: const EdgeInsets.symmetric(horizontal: 4),
    );
  }

  Widget _buildBody(BuildContext context, QuizEditorState state) {
    if (state is QuizEditorLoading || state is QuizEditorGenerating) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              state is QuizEditorGenerating
                  ? state.message
                  : (state as QuizEditorLoading).message ?? 'Loading...',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      );
    }

    if (state is QuizEditorSaving) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(state.message),
          ],
        ),
      );
    }

    if (state is QuizEditorLoaded) {
      return _buildEditorContent(context, state);
    }

    if (state is QuizEditorError && state.quiz != null) {
      return _buildEditorContent(context, QuizEditorLoaded(quiz: state.quiz!));
    }

    return const Center(child: Text('No quiz loaded'));
  }

  Widget _buildEditorContent(BuildContext context, QuizEditorLoaded state) {
    final quiz = state.quiz;
    final theme = Theme.of(context);

    return Column(
      children: [
        // Validation errors banner
        if (state.validationErrors.isNotEmpty)
          Container(
            width: double.infinity,
            color: Colors.red.shade100,
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.warning, color: Colors.red),
                    const SizedBox(width: 8),
                    Text(
                      'Please fix ${state.validationErrors.length} validation error(s)',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                ...state.validationErrors
                    .take(3)
                    .map(
                      (error) => Text(
                        '• ${error.message}',
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                if (state.validationErrors.length > 3)
                  Text(
                    '... and ${state.validationErrors.length - 3} more',
                    style: const TextStyle(color: Colors.red),
                  ),
              ],
            ),
          ),

        Expanded(
          child: SingleChildScrollView(
            controller: _scrollController,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Quiz Header (title, description, settings)
                QuizEditorHeader(
                  titleController: _titleController,
                  descriptionController: _descriptionController,
                  timePerQuestion: quiz.timePerQuestion,
                  onTitleChanged: (title) {
                    context.read<QuizEditorBloc>().add(
                      QuizEditorTitleUpdated(title: title),
                    );
                  },
                  onDescriptionChanged: (description) {
                    context.read<QuizEditorBloc>().add(
                      QuizEditorDescriptionUpdated(description: description),
                    );
                  },
                  onTimeChanged: (seconds) {
                    context.read<QuizEditorBloc>().add(
                      QuizEditorTimePerQuestionUpdated(seconds: seconds),
                    );
                  },
                ),

                const SizedBox(height: 24),

                // Questions section header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Questions (${quiz.questions.length})',
                      style: theme.textTheme.titleLarge,
                    ),
                    TextButton.icon(
                      onPressed: () => context.read<QuizEditorBloc>().add(
                        const QuizEditorQuestionAdded(),
                      ),
                      icon: const Icon(Icons.add),
                      label: const Text('Add Question'),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Questions list
                ReorderableListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: quiz.questions.length,
                  onReorder: (oldIndex, newIndex) {
                    context.read<QuizEditorBloc>().add(
                      QuizEditorQuestionsReordered(
                        oldIndex: oldIndex,
                        newIndex: newIndex,
                      ),
                    );
                  },
                  itemBuilder: (context, index) {
                    final question = quiz.questions[index];
                    final hasError = state.validationErrors.any(
                      (e) => e.questionIndex == index,
                    );

                    return QuestionEditorCard(
                      key: ValueKey(question.id),
                      questionIndex: index,
                      question: question,
                      hasError: hasError,
                      onQuestionTextChanged: (text) {
                        context.read<QuizEditorBloc>().add(
                          QuizEditorQuestionTextUpdated(
                            questionIndex: index,
                            questionText: text,
                          ),
                        );
                      },
                      onOptionChanged: (optionIndex, text) {
                        context.read<QuizEditorBloc>().add(
                          QuizEditorOptionUpdated(
                            questionIndex: index,
                            optionIndex: optionIndex,
                            optionText: text,
                          ),
                        );
                      },
                      onCorrectAnswerChanged: (correctIndex) {
                        context.read<QuizEditorBloc>().add(
                          QuizEditorCorrectAnswerUpdated(
                            questionIndex: index,
                            correctIndex: correctIndex,
                          ),
                        );
                      },
                      onExplanationChanged: (explanation) {
                        context.read<QuizEditorBloc>().add(
                          QuizEditorExplanationUpdated(
                            questionIndex: index,
                            explanation: explanation,
                          ),
                        );
                      },
                      onDelete: () {
                        _confirmDeleteQuestion(context, index);
                      },
                    );
                  },
                ),

                const SizedBox(height: 80), // Space for FAB
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget? _buildFab(BuildContext context, QuizEditorState state) {
    if (state is! QuizEditorLoaded) return null;

    return FloatingActionButton.extended(
      onPressed: () =>
          context.read<QuizEditorBloc>().add(const QuizEditorQuestionAdded()),
      icon: const Icon(Icons.add),
      label: const Text('Add Question'),
    );
  }

  void _handleBack(BuildContext context, bool hasChanges) {
    if (hasChanges) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Unsaved Changes'),
          content: const Text(
            'You have unsaved changes. Do you want to save before leaving?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                Navigator.of(context).pop(); // Go back
              },
              child: const Text('Discard'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                context.read<QuizEditorBloc>().add(
                  const QuizEditorSaveAsDraft(),
                );
                Navigator.of(context).pop(); // Close dialog
              },
              child: const Text('Save'),
            ),
          ],
        ),
      );
    } else {
      Navigator.of(context).pop();
    }
  }

  void _handleMenuAction(
    BuildContext context,
    String action,
    QuizEditorLoaded state,
  ) {
    switch (action) {
      case 'submit_review':
        context.read<QuizEditorBloc>().add(const QuizEditorSubmitForReview());
        break;
      case 'publish':
        _confirmPublish(context);
        break;
      case 'unpublish':
        context.read<QuizEditorBloc>().add(const QuizEditorUnpublish());
        break;
      case 'duplicate':
        context.read<QuizEditorBloc>().add(const QuizEditorDuplicate());
        break;
      case 'delete':
        _confirmDelete(context);
        break;
    }
  }

  void _showPreview(BuildContext context, QuizEntity quiz) {
    showDialog(
      context: context,
      builder: (context) => QuizPreviewDialog(quiz: quiz),
    );
  }

  void _confirmPublish(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Publish Quiz'),
        content: const Text(
          'Published quizzes will be visible to all students. '
          'Are you sure you want to publish this quiz?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.read<QuizEditorBloc>().add(const QuizEditorPublish());
            },
            child: const Text('Publish'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Quiz'),
        content: const Text(
          'This action cannot be undone. Are you sure you want to delete this quiz?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.of(context).pop();
              context.read<QuizEditorBloc>().add(const QuizEditorDelete());
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteQuestion(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Question'),
        content: Text('Are you sure you want to delete Question ${index + 1}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.of(dialogContext).pop();
              context.read<QuizEditorBloc>().add(
                QuizEditorQuestionDeleted(questionIndex: index),
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
