import 'package:equatable/equatable.dart';

/// Quiz status lifecycle
enum QuizStatus {
  draft('draft'),
  review('review'),
  published('published'),
  archived('archived');

  final String value;
  const QuizStatus(this.value);

  static QuizStatus fromString(String value) {
    return QuizStatus.values.firstWhere(
      (s) => s.value == value.toLowerCase(),
      orElse: () => QuizStatus.draft,
    );
  }

  /// Check if quiz is editable (draft or review)
  bool get isEditable => this == QuizStatus.draft || this == QuizStatus.review;

  /// Check if quiz is visible to students
  bool get isVisibleToStudents => this == QuizStatus.published;

  /// Display name for UI
  String get displayName {
    switch (this) {
      case QuizStatus.draft:
        return 'Draft';
      case QuizStatus.review:
        return 'Under Review';
      case QuizStatus.published:
        return 'Published';
      case QuizStatus.archived:
        return 'Archived';
    }
  }
}

/// Quiz entity representing an AI-generated quiz
class QuizEntity extends Equatable {
  final String id;
  final String lessonId;
  final String title;
  final String? description;
  final List<QuizQuestion> questions;
  final int timePerQuestion;

  // Status lifecycle fields
  final QuizStatus status;
  final bool isApproved; // Kept for backward compatibility
  final String? approvedBy;
  final DateTime? approvedAt;

  // Authorship tracking
  final String createdBy;
  final bool createdByAI;
  final String? lastEditedBy;
  final DateTime? lastEditedAt;

  final DateTime createdAt;
  final DateTime updatedAt;
  final int attemptCount;
  final double averageScore;

  const QuizEntity({
    required this.id,
    required this.lessonId,
    required this.title,
    this.description,
    required this.questions,
    this.timePerQuestion = 30,
    this.status = QuizStatus.draft,
    this.isApproved = false,
    this.approvedBy,
    this.approvedAt,
    required this.createdBy,
    this.createdByAI = false,
    this.lastEditedBy,
    this.lastEditedAt,
    required this.createdAt,
    required this.updatedAt,
    this.attemptCount = 0,
    this.averageScore = 0.0,
  });

  /// Total number of questions
  int get totalQuestions => questions.length;

  /// Total time for quiz in seconds
  int get totalTime => questions.length * timePerQuestion;

  /// Format total time as readable string
  String get formattedTime {
    final minutes = totalTime ~/ 60;
    final seconds = totalTime % 60;
    return seconds > 0 ? '${minutes}m ${seconds}s' : '${minutes}m';
  }

  /// Alias for formattedTime
  String get formattedTimeLimit => formattedTime;

  /// Check if quiz is AI generated
  bool get isAIGenerated => createdByAI;

  /// Passing score percentage
  int get passingScore => 70;

  /// Check if quiz is published
  bool get isPublished => status == QuizStatus.published;

  /// Check if quiz is in draft
  bool get isDraft => status == QuizStatus.draft;

  /// Check if quiz is under review
  bool get isUnderReview => status == QuizStatus.review;

  /// Check if quiz can be edited
  bool get canEdit => status.isEditable;

  /// Check if quiz is visible to students
  bool get isVisibleToStudents => status.isVisibleToStudents;

  /// Create a copy with updated fields
  QuizEntity copyWith({
    String? id,
    String? lessonId,
    String? title,
    String? description,
    List<QuizQuestion>? questions,
    int? timePerQuestion,
    QuizStatus? status,
    bool? isApproved,
    String? approvedBy,
    DateTime? approvedAt,
    String? createdBy,
    bool? createdByAI,
    String? lastEditedBy,
    DateTime? lastEditedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? attemptCount,
    double? averageScore,
  }) {
    return QuizEntity(
      id: id ?? this.id,
      lessonId: lessonId ?? this.lessonId,
      title: title ?? this.title,
      description: description ?? this.description,
      questions: questions ?? this.questions,
      timePerQuestion: timePerQuestion ?? this.timePerQuestion,
      status: status ?? this.status,
      isApproved: isApproved ?? this.isApproved,
      approvedBy: approvedBy ?? this.approvedBy,
      approvedAt: approvedAt ?? this.approvedAt,
      createdBy: createdBy ?? this.createdBy,
      createdByAI: createdByAI ?? this.createdByAI,
      lastEditedBy: lastEditedBy ?? this.lastEditedBy,
      lastEditedAt: lastEditedAt ?? this.lastEditedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      attemptCount: attemptCount ?? this.attemptCount,
      averageScore: averageScore ?? this.averageScore,
    );
  }

  @override
  List<Object?> get props => [
    id,
    lessonId,
    title,
    description,
    questions,
    timePerQuestion,
    status,
    isApproved,
    approvedBy,
    approvedAt,
    createdBy,
    createdByAI,
    lastEditedBy,
    lastEditedAt,
    createdAt,
    updatedAt,
    attemptCount,
    averageScore,
  ];
}

/// Individual quiz question
class QuizQuestion extends Equatable {
  final String id;
  final String question;
  final List<String> choices;
  final int correctIndex;
  final String explanation;
  final String? imageUrl;
  final String? hint;
  final QuestionDifficulty difficulty;
  final int orderIndex; // For reordering questions

  const QuizQuestion({
    required this.id,
    required this.question,
    required this.choices,
    required this.correctIndex,
    required this.explanation,
    this.imageUrl,
    this.hint,
    this.difficulty = QuestionDifficulty.medium,
    this.orderIndex = 0,
  });

  /// Get the correct answer text
  String get correctAnswer => choices[correctIndex];

  /// Alias for choices (options)
  List<String> get options => choices;

  /// Check if answer is correct
  bool isCorrect(int selectedIndex) => selectedIndex == correctIndex;

  /// Create a copy with updated fields
  QuizQuestion copyWith({
    String? id,
    String? question,
    List<String>? choices,
    int? correctIndex,
    String? explanation,
    String? imageUrl,
    String? hint,
    QuestionDifficulty? difficulty,
    int? orderIndex,
  }) {
    return QuizQuestion(
      id: id ?? this.id,
      question: question ?? this.question,
      choices: choices ?? this.choices,
      correctIndex: correctIndex ?? this.correctIndex,
      explanation: explanation ?? this.explanation,
      imageUrl: imageUrl ?? this.imageUrl,
      hint: hint ?? this.hint,
      difficulty: difficulty ?? this.difficulty,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }

  @override
  List<Object?> get props => [
    id,
    question,
    choices,
    correctIndex,
    explanation,
    imageUrl,
    hint,
    difficulty,
    orderIndex,
  ];
}

/// Question difficulty enum
enum QuestionDifficulty {
  easy('easy'),
  medium('medium'),
  hard('hard');

  final String value;
  const QuestionDifficulty(this.value);

  static QuestionDifficulty fromString(String value) {
    return QuestionDifficulty.values.firstWhere(
      (d) => d.value == value,
      orElse: () => QuestionDifficulty.medium,
    );
  }
}

/// Quiz attempt entity for tracking user attempts
class QuizAttemptEntity extends Equatable {
  final String id;
  final String quizId;
  final String lessonId;
  final String userId;
  final List<QuizAnswer> answers;
  final int score;
  final int totalQuestions;
  final int timeSpent;
  final DateTime startedAt;
  final DateTime completedAt;

  const QuizAttemptEntity({
    required this.id,
    required this.quizId,
    required this.lessonId,
    required this.userId,
    required this.answers,
    required this.score,
    required this.totalQuestions,
    required this.timeSpent,
    required this.startedAt,
    required this.completedAt,
  });

  /// Calculate percentage score
  double get percentage => (score / totalQuestions) * 100;

  /// Alias for percentage
  double get scorePercentage => percentage;

  /// Check if passed (70% or above)
  bool get passed => percentage >= 70;

  /// Alias for passed
  bool get isPassed => passed;

  /// Get number of correct answers
  int get correctCount => answers.where((a) => a.isCorrect).length;

  /// Get number of incorrect answers
  int get incorrectCount => answers.where((a) => !a.isCorrect).length;

  /// Format time taken
  String get formattedTimeTaken {
    final minutes = timeSpent ~/ 60;
    final seconds = timeSpent % 60;
    return '${minutes}m ${seconds}s';
  }

  @override
  List<Object?> get props => [
    id,
    quizId,
    lessonId,
    userId,
    answers,
    score,
    totalQuestions,
    timeSpent,
    startedAt,
    completedAt,
  ];
}

/// Individual answer in a quiz attempt
class QuizAnswer extends Equatable {
  final String questionId;
  final int selectedIndex;
  final int correctIndex;
  final bool isCorrect;
  final int timeSpent;

  const QuizAnswer({
    required this.questionId,
    required this.selectedIndex,
    required this.correctIndex,
    required this.isCorrect,
    this.timeSpent = 0,
  });

  @override
  List<Object?> get props => [
    questionId,
    selectedIndex,
    correctIndex,
    isCorrect,
    timeSpent,
  ];
}
