import 'package:equatable/equatable.dart';

/// Analytics entity for tracking user progress
class AnalyticsEntity extends Equatable {
  final String userId;
  final LearningStats learningStats;
  final List<DailyActivity> dailyActivities;
  final List<CategoryProgress> categoryProgress;
  final List<Achievement> achievements;
  final DateTime lastUpdated;

  const AnalyticsEntity({
    required this.userId,
    required this.learningStats,
    this.dailyActivities = const [],
    this.categoryProgress = const [],
    this.achievements = const [],
    required this.lastUpdated,
  });

  @override
  List<Object?> get props => [
    userId,
    learningStats,
    dailyActivities,
    categoryProgress,
    achievements,
    lastUpdated,
  ];
}

/// Overall learning statistics
class LearningStats extends Equatable {
  final int totalLessonsViewed;
  final int totalLessonsCompleted;
  final int totalQuizzesTaken;
  final int totalQuizzesPassed;
  final int totalTimeSpentMinutes;
  final double averageQuizScore;
  final int currentStreak;
  final int longestStreak;
  final int totalPoints;
  final DateTime? lastActivityDate;

  const LearningStats({
    this.totalLessonsViewed = 0,
    this.totalLessonsCompleted = 0,
    this.totalQuizzesTaken = 0,
    this.totalQuizzesPassed = 0,
    this.totalTimeSpentMinutes = 0,
    this.averageQuizScore = 0.0,
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.totalPoints = 0,
    this.lastActivityDate,
  });

  /// Format total time as readable string
  String get formattedTotalTime {
    if (totalTimeSpentMinutes < 60) {
      return '$totalTimeSpentMinutes min';
    }
    final hours = totalTimeSpentMinutes ~/ 60;
    final mins = totalTimeSpentMinutes % 60;
    return mins > 0 ? '${hours}h ${mins}m' : '${hours}h';
  }

  /// Quiz pass rate percentage
  double get quizPassRate => totalQuizzesTaken > 0
      ? (totalQuizzesPassed / totalQuizzesTaken) * 100
      : 0;

  @override
  List<Object?> get props => [
    totalLessonsViewed,
    totalLessonsCompleted,
    totalQuizzesTaken,
    totalQuizzesPassed,
    totalTimeSpentMinutes,
    averageQuizScore,
    currentStreak,
    longestStreak,
    totalPoints,
    lastActivityDate,
  ];
}

/// Daily activity tracking
class DailyActivity extends Equatable {
  final DateTime date;
  final int lessonsViewed;
  final int quizzesTaken;
  final int timeSpentMinutes;
  final int pointsEarned;

  const DailyActivity({
    required this.date,
    this.lessonsViewed = 0,
    this.quizzesTaken = 0,
    this.timeSpentMinutes = 0,
    this.pointsEarned = 0,
  });

  @override
  List<Object?> get props => [
    date,
    lessonsViewed,
    quizzesTaken,
    timeSpentMinutes,
    pointsEarned,
  ];
}

/// Category-specific progress
class CategoryProgress extends Equatable {
  final String category;
  final int totalLessons;
  final int completedLessons;
  final int totalQuizzes;
  final int passedQuizzes;
  final double averageScore;

  const CategoryProgress({
    required this.category,
    this.totalLessons = 0,
    this.completedLessons = 0,
    this.totalQuizzes = 0,
    this.passedQuizzes = 0,
    this.averageScore = 0.0,
  });

  /// Completion percentage
  double get completionPercentage =>
      totalLessons > 0 ? (completedLessons / totalLessons) * 100 : 0;

  @override
  List<Object?> get props => [
    category,
    totalLessons,
    completedLessons,
    totalQuizzes,
    passedQuizzes,
    averageScore,
  ];
}

/// Achievement/badge entity
class Achievement extends Equatable {
  final String id;
  final String title;
  final String description;
  final String iconUrl;
  final AchievementType type;
  final int requirement;
  final int currentProgress;
  final bool isUnlocked;
  final DateTime? unlockedAt;

  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.iconUrl,
    required this.type,
    this.requirement = 1,
    this.currentProgress = 0,
    this.isUnlocked = false,
    this.unlockedAt,
  });

  /// Progress percentage
  double get progressPercentage =>
      requirement > 0 ? (currentProgress / requirement) * 100 : 0;

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    iconUrl,
    type,
    requirement,
    currentProgress,
    isUnlocked,
    unlockedAt,
  ];
}

/// Achievement types
enum AchievementType {
  lessonStreak('lesson_streak'),
  quizMaster('quiz_master'),
  explorer('explorer'),
  perfectScore('perfect_score'),
  speedLearner('speed_learner'),
  dedicated('dedicated'),
  socialLearner('social_learner');

  final String value;
  const AchievementType(this.value);

  static AchievementType fromString(String value) {
    return AchievementType.values.firstWhere(
      (t) => t.value == value,
      orElse: () => AchievementType.explorer,
    );
  }
}
