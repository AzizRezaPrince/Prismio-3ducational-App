import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../../features/quiz/domain/entities/quiz_entity.dart';

/// Service for generating quizzes using Google Generative AI
///
/// This service ensures that:
/// 1. Questions are generated ONLY from the provided lesson content
/// 2. Output format is strictly JSON MCQ format
/// 3. External knowledge is prohibited
/// 4. Difficulty levels are respected
class QuizGenerationService {
  final GenerativeModel _model;

  QuizGenerationService({required String apiKey})
    : _model = GenerativeModel(model: 'gemini-1.5-flash', apiKey: apiKey);

  /// Generate quiz questions from lesson content
  ///
  /// Ensures questions are generated ONLY from the lesson content by:
  /// - Explicitly instructing the AI to use only provided content
  /// - Parsing and validating JSON output
  /// - Returning error if content is insufficient
  ///
  /// Parameters:
  /// - [lessonTitle]: Title of the lesson
  /// - [lessonContent]: Full content of the lesson (MUST CONTAIN THE MATERIAL)
  /// - [numQuestions]: Number of questions to generate (typically 5-10)
  /// - [difficulty]: 'easy', 'medium', or 'hard'
  ///
  /// Returns:
  /// - List of QuizQuestion objects on success
  /// - Throws QuizGenerationException on failure
  Future<List<QuizQuestion>> generateQuizQuestions({
    required String lessonTitle,
    required String lessonContent,
    required int numQuestions,
    required String difficulty,
  }) async {
    // Validate input
    if (lessonContent.trim().isEmpty) {
      throw QuizGenerationException('Lesson content is empty');
    }

    if (numQuestions < 1 || numQuestions > 20) {
      throw QuizGenerationException(
        'Number of questions must be between 1 and 20',
      );
    }

    final validDifficulties = ['easy', 'medium', 'hard'];
    if (!validDifficulties.contains(difficulty)) {
      throw QuizGenerationException('Invalid difficulty level: $difficulty');
    }

    // Build the system prompt - CRITICAL: Enforce lesson-only constraint
    final systemPrompt = _buildSystemPrompt(difficulty);

    // Build the user prompt with lesson content - includes system prompt
    final userPrompt = '''$systemPrompt

${_buildUserPrompt(lessonTitle: lessonTitle, lessonContent: lessonContent, numQuestions: numQuestions, difficulty: difficulty)}''';

    try {
      // Call Gemini API
      final response = await _model.generateContent([Content.text(userPrompt)]);

      if (response.text == null || response.text!.isEmpty) {
        throw QuizGenerationException('Empty response from AI model');
      }

      // Parse JSON response
      final questions = _parseJsonResponse(response.text!);

      if (questions.isEmpty) {
        throw QuizGenerationException('No valid questions generated');
      }

      if (questions.length < numQuestions) {
        throw QuizGenerationException(
          'Generated ${questions.length} questions, but $numQuestions were requested',
        );
      }

      return questions;
    } on GenerativeAIException catch (e) {
      throw QuizGenerationException('AI API Error: ${e.message}');
    } catch (e) {
      throw QuizGenerationException(
        'Unexpected error during quiz generation: $e',
      );
    }
  }

  /// Build system prompt that enforces lesson-only constraint
  String _buildSystemPrompt(String difficulty) {
    return '''You are an educational quiz generator assistant. Your ONLY job is to create multiple-choice questions based on PROVIDED LESSON CONTENT ONLY.

CRITICAL CONSTRAINTS - NEVER VIOLATE THESE:
1. Generate questions EXCLUSIVELY from the provided lesson content
2. Do NOT use external knowledge or information not in the lesson
3. Do NOT invent facts that weren't explicitly mentioned
4. Do NOT include trivia or common knowledge beyond the lesson
5. If lesson content is insufficient, return empty questions array with "generationError"

DIFFICULTY LEVELS:
- easy: Direct recall questions, straightforward concepts from the lesson
- medium: Application questions, requires understanding of multiple concepts
- hard: Analysis/synthesis questions, combining multiple lesson concepts

OUTPUT FORMAT - MUST BE VALID JSON:
{
  "generationError": null or string if generation failed,
  "questions": [
    {
      "question": "Question text based on lesson content",
      "choices": ["Option A", "Option B", "Option C", "Option D"],
      "correctIndex": 0,
      "explanation": "Detailed explanation referencing lesson content",
      "difficulty": "easy|medium|hard"
    }
  ]
}

VALIDATION RULES:
- Each question MUST have exactly 4 options
- correctIndex MUST be 0-3
- explanation MUST reference the lesson content
- difficulty MUST match requested level
- All text must be clear and appropriate for students

If you cannot generate sufficient questions from the lesson alone, return:
{"generationError": "Insufficient lesson content to generate the requested number of questions", "questions": []}''';
  }

  /// Build user prompt with lesson content
  String _buildUserPrompt({
    required String lessonTitle,
    required String lessonContent,
    required int numQuestions,
    required String difficulty,
  }) {
    return '''LESSON INFORMATION:
Title: $lessonTitle

LESSON CONTENT (BASE ONLY QUESTIONS ON THIS):
---START OF LESSON CONTENT---
$lessonContent
---END OF LESSON CONTENT---

TASK:
Generate exactly $numQuestions multiple-choice questions at $difficulty difficulty level.

Requirements:
1. Questions MUST be based ONLY on the lesson content above
2. Each question must have exactly 4 choices
3. Provide clear explanation for why the answer is correct
4. Vary question types (factual recall, application, inference from content)
5. Return valid JSON format

Generate the quiz now:''';
  }

  /// Parse JSON response from AI model
  List<QuizQuestion> _parseJsonResponse(String responseText) {
    try {
      // Extract JSON from response (AI might include extra text)
      final jsonMatch = RegExp(r'\{[\s\S]*\}').firstMatch(responseText);
      if (jsonMatch == null) {
        throw FormatException('No JSON found in response');
      }

      final jsonString = jsonMatch.group(0)!;
      final json = jsonDecode(jsonString) as Map<String, dynamic>;

      // Check for generation error
      final generationError = json['generationError'] as String?;
      if (generationError != null && generationError.isNotEmpty) {
        throw QuizGenerationException('AI Generation Error: $generationError');
      }

      // Parse questions
      final questionsJson = json['questions'] as List<dynamic>? ?? [];
      final questions = <QuizQuestion>[];

      for (int i = 0; i < questionsJson.length; i++) {
        final q = questionsJson[i] as Map<String, dynamic>;

        try {
          final question = QuizQuestion(
            id: 'q_${DateTime.now().millisecondsSinceEpoch}_$i',
            question: (q['question'] as String? ?? '').trim(),
            choices: List<String>.from(
              (q['choices'] as List<dynamic>? ?? []).map(
                (c) => c.toString().trim(),
              ),
            ),
            correctIndex: (q['correctIndex'] as num?)?.toInt() ?? 0,
            explanation: (q['explanation'] as String? ?? '').trim(),
            difficulty: QuestionDifficulty.fromString(
              q['difficulty'] as String? ?? 'medium',
            ),
            orderIndex: i,
          );

          // Validate question
          if (_isValidQuestion(question)) {
            questions.add(question);
          }
        } catch (e) {
          // Skip invalid questions
          continue;
        }
      }

      return questions;
    } catch (e) {
      throw FormatException('Failed to parse AI response: $e');
    }
  }

  /// Validate question structure and content
  bool _isValidQuestion(QuizQuestion question) {
    // Check all required fields are present and non-empty
    if (question.question.isEmpty ||
        question.choices.isEmpty ||
        question.explanation.isEmpty) {
      return false;
    }

    // Check exactly 4 choices
    if (question.choices.length != 4) {
      return false;
    }

    // Check correctIndex is valid
    if (question.correctIndex < 0 || question.correctIndex >= 4) {
      return false;
    }

    // Check no empty choices
    if (question.choices.any((c) => c.isEmpty)) {
      return false;
    }

    // Check min length for question and explanation
    if (question.question.length < 10 || question.explanation.length < 10) {
      return false;
    }

    return true;
  }
}

/// Exception thrown by quiz generation service
class QuizGenerationException implements Exception {
  final String message;

  QuizGenerationException(this.message);

  @override
  String toString() => 'QuizGenerationException: $message';
}
