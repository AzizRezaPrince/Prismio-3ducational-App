import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/quiz_entity.dart';

/// Quiz model for Firestore serialization
class QuizModel extends QuizEntity {
  const QuizModel({
    required super.id,
    required super.lessonId,
    required super.title,
    super.description,
    required super.questions,
    super.timePerQuestion,
    super.status,
    super.isApproved,
    super.approvedBy,
    super.approvedAt,
    required super.createdBy,
    super.createdByAI,
    super.lastEditedBy,
    super.lastEditedAt,
    required super.createdAt,
    required super.updatedAt,
    super.attemptCount,
    super.averageScore,
  });

  /// Create from Firestore document
  factory QuizModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return QuizModel(
      id: doc.id,
      lessonId: data['lessonId'] ?? '',
      title: data['title'] ?? '',
      description: data['description'],
      questions:
          (data['questions'] as List<dynamic>?)
              ?.map((q) => QuizQuestionModel.fromMap(q))
              .toList() ??
          [],
      timePerQuestion: data['timePerQuestion'] ?? 30,
      status: QuizStatus.fromString(data['status'] ?? 'draft'),
      isApproved: data['isApproved'] ?? false,
      approvedBy: data['approvedBy'],
      approvedAt: (data['approvedAt'] as Timestamp?)?.toDate(),
      createdBy: data['createdBy'] ?? '',
      createdByAI: data['createdByAI'] ?? false,
      lastEditedBy: data['lastEditedBy'],
      lastEditedAt: (data['lastEditedAt'] as Timestamp?)?.toDate(),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      attemptCount: data['attemptCount'] ?? 0,
      averageScore: (data['averageScore'] ?? 0).toDouble(),
    );
  }

  /// Create from Map
  factory QuizModel.fromMap(Map<String, dynamic> map, {String? id}) {
    return QuizModel(
      id: id ?? map['id'] ?? '',
      lessonId: map['lessonId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'],
      questions:
          (map['questions'] as List<dynamic>?)
              ?.map((q) => QuizQuestionModel.fromMap(q))
              .toList() ??
          [],
      timePerQuestion: map['timePerQuestion'] ?? 30,
      status: QuizStatus.fromString(map['status'] ?? 'draft'),
      isApproved: map['isApproved'] ?? false,
      approvedBy: map['approvedBy'],
      approvedAt: map['approvedAt'] is Timestamp
          ? (map['approvedAt'] as Timestamp).toDate()
          : DateTime.tryParse(map['approvedAt'] ?? ''),
      createdBy: map['createdBy'] ?? '',
      createdByAI: map['createdByAI'] ?? false,
      lastEditedBy: map['lastEditedBy'],
      lastEditedAt: map['lastEditedAt'] is Timestamp
          ? (map['lastEditedAt'] as Timestamp).toDate()
          : DateTime.tryParse(map['lastEditedAt'] ?? ''),
      createdAt: map['createdAt'] is Timestamp
          ? (map['createdAt'] as Timestamp).toDate()
          : DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
      updatedAt: map['updatedAt'] is Timestamp
          ? (map['updatedAt'] as Timestamp).toDate()
          : DateTime.tryParse(map['updatedAt'] ?? '') ?? DateTime.now(),
      attemptCount: map['attemptCount'] ?? 0,
      averageScore: (map['averageScore'] ?? 0).toDouble(),
    );
  }

  /// Create from entity
  factory QuizModel.fromEntity(QuizEntity entity) {
    return QuizModel(
      id: entity.id,
      lessonId: entity.lessonId,
      title: entity.title,
      description: entity.description,
      questions: entity.questions,
      timePerQuestion: entity.timePerQuestion,
      status: entity.status,
      isApproved: entity.isApproved,
      approvedBy: entity.approvedBy,
      approvedAt: entity.approvedAt,
      createdBy: entity.createdBy,
      createdByAI: entity.createdByAI,
      lastEditedBy: entity.lastEditedBy,
      lastEditedAt: entity.lastEditedAt,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      attemptCount: entity.attemptCount,
      averageScore: entity.averageScore,
    );
  }

  /// Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'lessonId': lessonId,
      'title': title,
      'description': description,
      'questions': questions
          .map((q) => (q as QuizQuestionModel).toMap())
          .toList(),
      'timePerQuestion': timePerQuestion,
      'status': status.value,
      'isApproved': isApproved,
      'approvedBy': approvedBy,
      'approvedAt': approvedAt != null ? Timestamp.fromDate(approvedAt!) : null,
      'createdBy': createdBy,
      'createdByAI': createdByAI,
      'lastEditedBy': lastEditedBy,
      'lastEditedAt': lastEditedAt != null
          ? Timestamp.fromDate(lastEditedAt!)
          : null,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'attemptCount': attemptCount,
      'averageScore': averageScore,
    };
  }

  /// Copy with updated fields
  @override
  QuizModel copyWith({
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
    return QuizModel(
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
}

/// Quiz question model
class QuizQuestionModel extends QuizQuestion {
  const QuizQuestionModel({
    required super.id,
    required super.question,
    required super.choices,
    required super.correctIndex,
    required super.explanation,
    super.imageUrl,
    super.hint,
    super.difficulty,
    super.orderIndex,
  });

  factory QuizQuestionModel.fromMap(Map<String, dynamic> map) {
    return QuizQuestionModel(
      id: map['id'] ?? '',
      question: map['question'] ?? '',
      choices: List<String>.from(map['choices'] ?? []),
      correctIndex: map['correctIndex'] ?? 0,
      explanation: map['explanation'] ?? '',
      imageUrl: map['imageUrl'],
      hint: map['hint'],
      difficulty: QuestionDifficulty.fromString(map['difficulty'] ?? 'medium'),
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'question': question,
      'choices': choices,
      'correctIndex': correctIndex,
      'explanation': explanation,
      'imageUrl': imageUrl,
      'hint': hint,
      'difficulty': difficulty.value,
      'orderIndex': orderIndex,
    };
  }

  /// Copy with updated fields
  @override
  QuizQuestionModel copyWith({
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
    return QuizQuestionModel(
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
}

/// Quiz attempt model
class QuizAttemptModel extends QuizAttemptEntity {
  const QuizAttemptModel({
    required super.id,
    required super.quizId,
    required super.lessonId,
    required super.userId,
    required super.answers,
    required super.score,
    required super.totalQuestions,
    required super.timeSpent,
    required super.startedAt,
    required super.completedAt,
  });

  factory QuizAttemptModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return QuizAttemptModel(
      id: doc.id,
      quizId: data['quizId'] ?? '',
      lessonId: data['lessonId'] ?? '',
      userId: data['userId'] ?? '',
      answers:
          (data['answers'] as List<dynamic>?)
              ?.map((a) => QuizAnswerModel.fromMap(a))
              .toList() ??
          [],
      score: data['score'] ?? 0,
      totalQuestions: data['totalQuestions'] ?? 0,
      timeSpent: data['timeSpent'] ?? 0,
      startedAt: (data['startedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      completedAt:
          (data['completedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  factory QuizAttemptModel.fromMap(Map<String, dynamic> map, {String? id}) {
    return QuizAttemptModel(
      id: id ?? map['id'] ?? '',
      quizId: map['quizId'] ?? '',
      lessonId: map['lessonId'] ?? '',
      userId: map['userId'] ?? '',
      answers:
          (map['answers'] as List<dynamic>?)
              ?.map((a) => QuizAnswerModel.fromMap(a))
              .toList() ??
          [],
      score: map['score'] ?? 0,
      totalQuestions: map['totalQuestions'] ?? 0,
      timeSpent: map['timeSpent'] ?? 0,
      startedAt: map['startedAt'] is Timestamp
          ? (map['startedAt'] as Timestamp).toDate()
          : DateTime.tryParse(map['startedAt'] ?? '') ?? DateTime.now(),
      completedAt: map['completedAt'] is Timestamp
          ? (map['completedAt'] as Timestamp).toDate()
          : DateTime.tryParse(map['completedAt'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'quizId': quizId,
      'lessonId': lessonId,
      'userId': userId,
      'answers': answers.map((a) => (a as QuizAnswerModel).toMap()).toList(),
      'score': score,
      'totalQuestions': totalQuestions,
      'timeSpent': timeSpent,
      'startedAt': Timestamp.fromDate(startedAt),
      'completedAt': Timestamp.fromDate(completedAt),
    };
  }
}

/// Quiz answer model
class QuizAnswerModel extends QuizAnswer {
  const QuizAnswerModel({
    required super.questionId,
    required super.selectedIndex,
    required super.correctIndex,
    required super.isCorrect,
    super.timeSpent,
  });

  factory QuizAnswerModel.fromMap(Map<String, dynamic> map) {
    return QuizAnswerModel(
      questionId: map['questionId'] ?? '',
      selectedIndex: map['selectedIndex'] ?? -1,
      correctIndex: map['correctIndex'] ?? 0,
      isCorrect: map['isCorrect'] ?? false,
      timeSpent: map['timeSpent'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'questionId': questionId,
      'selectedIndex': selectedIndex,
      'correctIndex': correctIndex,
      'isCorrect': isCorrect,
      'timeSpent': timeSpent,
    };
  }
}
