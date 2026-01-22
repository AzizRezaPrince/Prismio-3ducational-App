import 'package:flutter/material.dart';

/// App-wide constants
class AppConstants {
  static const String appName = 'Prismio';
  static const String appVersion = '1.0.0';

  // Firebase Firestore Collection Names
  static const String usersCollection = 'users';
  static const String threeDModelsCollection = 'threeDModels';
  static const String lessonsCollection = 'lessons';
  static const String quizzesCollection = 'quizzes';
  static const String classesCollection = 'classes';
  static const String enrollmentsCollection = 'enrollments';
  static const String lessonProgressCollection = 'lessonProgress';
  static const String quizAttemptsCollection = 'quizAttempts';
  static const String studentProgressCollection = 'studentProgress';
  static const String subscriptionsCollection = 'subscriptions';
  static const String adminActionLogsCollection = 'adminActionLogs';
  static const String contentCategoriesCollection = 'contentCategories';
  static const String learningPathsCollection = 'learningPaths';
  static const String resourcesCollection = 'resources';
  static const String achievementsCollection = 'achievements';
  static const String badgesCollection = 'badges';
  static const String announcementsCollection = 'announcements';
  static const String paymentTransactionsCollection = 'paymentTransactions';
  static const String appReviewsCollection = 'appReviews';
  static const String bugReportsCollection = 'bugReports';
  static const String supportTicketsCollection = 'supportTickets';
  static const String discussionTopicsCollection = 'discussionTopics';
  static const String discussionPostsCollection = 'posts'; // Subcollection of discussionTopics
  static const String eventsCollection = 'events';
  static const String leaderboardEntriesCollection = 'leaderboardEntries';
  static const String notificationsCollection = 'notifications';
  static const String feedbackCollection = 'feedback';
  static const String userActivitiesCollection = 'userActivities';
  static const String appSettingsCollection = 'appSettings'; // For global app settings

  // Storage paths
  static const String userProfileImagesPath = 'users/profile_images';
  static const String threeDModelsPath = 'content/3d_models';
  static const String lessonContentPath = 'content/lessons'; // Videos, images, etc.
  static const String quizImagesPath = 'content/quizzes/images';
  static const String resourceFilesPath = 'content/resources';
  static const String reportFilesPath = 'reports';

  // Default values
  static const int defaultPaginationLimit = 20;
  static const String defaultProfileImageUrl = 'https://via.placeholder.com/150/0000FF/FFFFFF?text=User';

  // Timeouts
  static const Duration defaultApiTimeout = Duration(seconds: 30);
  static const Duration defaultCacheDuration = Duration(hours: 1);

  // UI related
  static const double defaultPadding = 16.0;
  static const double defaultBorderRadius = 8.0;

  // Roles
  static const String adminRole = 'admin';
  static const String educatorRole = 'educator';
  static const String studentRole = 'student';

  // RevenueCat Product IDs (Example - replace with actual IDs)
  static const String premiumSubscriptionID = 'premium_monthly';
  static const String lifetimeSubscriptionID = 'lifetime_access';

  // Gemini AI model IDs
  static const String geminiProModel = 'gemini-pro';

  // Supported Locales
  static const List<Locale> supportedLocales = [
    Locale('en', ''), // English
    Locale('es', ''), // Spanish
  ];
}
