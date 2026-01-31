/// Asset paths for images, icons, and animations
class AssetPaths {
  AssetPaths._();

  // Base paths
  static const String _images = 'assets/images';
  static const String _icons = 'assets/icons';
  static const String _animations = 'assets/animations';
  static const String _models = 'assets/models';

  // Images
  static const String logo = '$_images/logo.png';
  static const String logoLight = '$_images/logo_light.png';
  static const String logoDark = '$_images/logo_dark.png';
  static const String onboarding1 = '$_images/onboarding_1.png';
  static const String onboarding2 = '$_images/onboarding_2.png';
  static const String onboarding3 = '$_images/onboarding_3.png';
  static const String placeholder = '$_images/placeholder.png';
  static const String emptyState = '$_images/empty_state.png';
  static const String errorState = '$_images/error_state.png';
  static const String noInternet = '$_images/no_internet.png';

  // Icons
  static const String icHome = '$_icons/ic_home.svg';
  static const String icLessons = '$_icons/ic_lessons.svg';
  static const String icQuiz = '$_icons/ic_quiz.svg';
  static const String icProfile = '$_icons/ic_profile.svg';
  static const String ic3D = '$_icons/ic_3d.svg';
  static const String icAR = '$_icons/ic_ar.svg';
  static const String icDownload = '$_icons/ic_download.svg';
  static const String icOffline = '$_icons/ic_offline.svg';
  static const String icGoogle = '$_icons/ic_google.svg';

  // Animations (Lottie)
  static const String loadingAnimation = '$_animations/loading.json';
  static const String successAnimation = '$_animations/success.json';
  static const String errorAnimation = '$_animations/error.json';
  static const String emptyAnimation = '$_animations/empty.json';
  static const String quizAnimation = '$_animations/quiz.json';
  static const String celebrationAnimation = '$_animations/celebration.json';

  // Sample 3D Models
  static const String sampleModel = '$_models/sample.glb';
}
