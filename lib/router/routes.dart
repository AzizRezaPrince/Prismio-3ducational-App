/// Defines all named routes used in the application.
/// This helps in maintaining a single source of truth for route paths
/// and avoids typos.
class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String home = '/home';

  // Profile & Settings
  static const String profile = '/home/profile';
  static const String editProfile = '/home/profile/edit';
  static const String settings = '/home/profile/settings';

  // 3D Models
  static const String threeDModelList = '/home/3d-models';
  static String threeDModelDetail(String modelId) => '/home/3d-models/$modelId';
  static const String addThreeDModel = '/home/admin/content/3d-models/add';
  static String editThreeDModel(String modelId) => '/home/admin/content/3d-models/edit/$modelId';

  // Lessons
  static const String lessonList = '/home/lessons';
  static String lessonDetail(String lessonId) => '/home/lessons/$lessonId';
  static String lessonViewer(String lessonId) => '/home/lessons/$lessonId/view';
  static const String addLesson = '/home/admin/content/lessons/add';
  static String editLesson(String lessonId) => '/home/admin/content/lessons/edit/$lessonId';

  // Quizzes
  static const String quizList = '/home/quizzes';
  static String quizDetail(String quizId) => '/home/quizzes/$quizId';
  static String quizAttempt(String quizId) => '/home/quizzes/$quizId/attempt';
  static String quizResult(String quizId, String attemptId) => '/home/quizzes/$quizId/result/$attemptId';
  static const String addQuiz = '/home/admin/content/quizzes/add';
  static String editQuiz(String quizId) => '/home/admin/content/quizzes/edit/$quizId';

  // Classes
  static const String classList = '/home/classes';
  static String classDetail(String classId) => '/home/classes/$classId';

  // Student Progress
  static const String studentProgress = '/home/student-progress';

  // Subscriptions
  static const String subscriptions = '/home/subscriptions';

  // Admin Panel
  static const String adminDashboard = '/home/admin';
  static const String userManagement = '/home/admin/users';
  static const String contentManagement = '/home/admin/content';

  // Offline Mode
  static const String offlineContent = '/home/offline-content';

  // Notifications
  static const String notifications = '/home/notifications';

  // Chat
  static const String chat = '/home/chat'; // General chat or AI chat

  // Search
  static const String search = '/home/search';

  // Feedback
  static const String feedback = '/home/feedback';

  // Reporting
  static const String reporting = '/home/reporting';

  // Learning Paths
  static const String learningPathList = '/home/learning-paths';
  static String learningPathDetail(String pathId) => '/home/learning-paths/$pathId';

  // Gamification
  static const String achievements = '/home/achievements';
  static const String leaderboard = '/home/leaderboard';

  // Announcements
  static const String announcements = '/home/announcements';

  // Discussion Forums
  static const String discussionList = '/home/discussions';
  static String discussionDetail(String topicId) => '/home/discussions/$topicId';

  // Events
  static const String eventList = '/home/events';
  static String eventDetail(String eventId) => '/home/events/$eventId';

  // Support
  static const String support = '/home/support';
}
