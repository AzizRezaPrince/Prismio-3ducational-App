/// App-wide constants
class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'Prismio';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Interactive 3D Learning for CSE Students';

  // Firebase Collections
  static const String usersCollection = 'users';
  static const String lessonsCollection = 'lessons';
  static const String modelsCollection = 'models';
  static const String quizzesCollection = 'quizzes';
  static const String analyticsCollection = 'analytics';
  static const String categoriesCollection = 'categories';

  // Storage Paths
  static const String modelsStoragePath = 'models';
  static const String thumbnailsStoragePath = 'thumbnails';
  static const String lessonsStoragePath = 'lessons';
  static const String profilePhotosStoragePath = 'users';

  // Profile Photos
  static const String profilePhotosSubcollection = 'profilePhotos';
  static const int maxProfilePhotoSize = 5242880; // 5 MB
  static const List<String> allowedPhotoExtensions = [
    'jpg',
    'jpeg',
    'png',
    'gif',
    'webp',
  ];

  // Hive Boxes
  static const String userBox = 'user_box';
  static const String lessonsBox = 'lessons_box';
  static const String modelsBox = 'models_box';
  static const String quizzesBox = 'quizzes_box';
  static const String settingsBox = 'settings_box';
  static const String progressBox = 'progress_box';

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxQuizQuestions = 10;

  // Cache Duration
  static const Duration cacheDuration = Duration(hours: 24);
  static const Duration modelCacheDuration = Duration(days: 7);

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 350);
  static const Duration longAnimation = Duration(milliseconds: 500);

  // 3D Viewer Settings
  static const double defaultZoom = 1.0;
  static const double minZoom = 0.5;
  static const double maxZoom = 3.0;
  static const double defaultRotationSpeed = 1.0;

  // Quiz Settings
  static const int quizTimePerQuestion = 30; // seconds
  static const int passingScore = 70; // percentage

  // User Roles
  static const String roleStudent = 'student';
  static const String roleTeacher = 'teacher';
  static const String roleAdmin = 'admin';
}
