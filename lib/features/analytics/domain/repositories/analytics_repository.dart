import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/analytics_entity.dart';

/// Analytics repository interface
abstract class AnalyticsRepository {
  /// Get user analytics
  Future<Either<Failure, AnalyticsEntity>> getUserAnalytics(String userId);

  /// Get learning statistics
  Future<Either<Failure, LearningStats>> getLearningStats(String userId);

  /// Get daily activities for a date range
  Future<Either<Failure, List<DailyActivity>>> getDailyActivities({
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
  });

  /// Get category progress
  Future<Either<Failure, List<CategoryProgress>>> getCategoryProgress(
    String userId,
  );

  /// Get user achievements
  Future<Either<Failure, List<Achievement>>> getAchievements(String userId);

  /// Log lesson view
  Future<Either<Failure, void>> logLessonView({
    required String userId,
    required String lessonId,
    required int timeSpentSeconds,
  });

  /// Log quiz completion
  Future<Either<Failure, void>> logQuizCompletion({
    required String userId,
    required String quizId,
    required String lessonId,
    required int score,
    required int totalQuestions,
  });

  /// Update streak
  Future<Either<Failure, int>> updateStreak(String userId);

  /// Award achievement
  Future<Either<Failure, void>> awardAchievement({
    required String userId,
    required String achievementId,
  });

  /// Get leaderboard
  Future<Either<Failure, List<Map<String, dynamic>>>> getLeaderboard({
    int limit = 10,
    String? category,
  });

  /// Get personalized lesson recommendations
  Future<Either<Failure, List<String>>> getRecommendedLessonIds(
    String userId, {
    int limit = 5,
  });

  /// Sync offline analytics data
  Future<Either<Failure, void>> syncOfflineData(String userId);
}
