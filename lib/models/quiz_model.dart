import 'package:freezed_annotation/freezed_annotation.dart';

part 'quiz_model.freezed.dart';
part 'quiz_model.g.dart';

/// Represents a quiz in the application.
@freezed
class Quiz with _$Quiz {
  const factory Quiz({
    required String id,
    required String title,
    required String description,
    required List<Question> questions,
    @Default([]) List<String> categories,
    @Default([]) List<String> tags,
    @Default(0) int durationMinutes,
    @Default(0) int pointsAwarded,
    @Default(false) bool isPremium,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Quiz;

  factory Quiz.fromJson(Map<String, dynamic> json) => _$QuizFromJson(json);
}

/// Represents a question within a quiz.
@freezed
class Question with _$Question {
  const factory Question({
    required String id,
    required String text,
    required QuestionType type,
    String? imageUrl,
    @Default([]) List<Option> options, // For single/multiple choice
    String? correctAnswer, // For fill-in-the-blanks or true/false (as "true"/"false")
    String? explanation,
  }) = _Question;

  factory Question.fromJson(Map<String, dynamic> json) => _$QuestionFromJson(json);
}

/// Represents an option for a multiple-choice or single-choice question.
@freezed
class Option with _$Option {
  const factory Option({
    required String id,
    required String text,
    @Default(false) bool isCorrect,
  }) = _Option;

  factory Option.fromJson(Map<String, dynamic> json) => _$OptionFromJson(json);
}

/// Defines the types of questions allowed in a quiz.
enum QuestionType {
  @JsonValue('single_choice')
  singleChoice,
  @JsonValue('multiple_choice')
  multipleChoice,
  @JsonValue('true_false')
  trueFalse,
  @JsonValue('fill_in_the_blanks')
  fillInTheBlanks,
}
