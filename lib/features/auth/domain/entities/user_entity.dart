import 'package:equatable/equatable.dart';

/// User entity representing app users
class UserEntity extends Equatable {
  final String id;
  final String email;
  final String displayName;
  final String? photoUrl;
  final UserRole role;
  final SubscriptionStatus subscriptionStatus;
  final DateTime createdAt;
  final DateTime? lastLoginAt;
  final UserProgress? progress;
  final bool isEmailVerified;

  const UserEntity({
    required this.id,
    required this.email,
    required this.displayName,
    this.photoUrl,
    this.role = UserRole.student,
    this.subscriptionStatus = SubscriptionStatus.free,
    required this.createdAt,
    this.lastLoginAt,
    this.progress,
    this.isEmailVerified = false,
  });

  /// Check if user is teacher or admin
  bool get canManageContent =>
      role == UserRole.teacher || role == UserRole.admin;

  /// Check if user is admin
  bool get isAdmin => role == UserRole.admin;

  /// Check if user has premium access
  bool get hasPremiumAccess =>
      subscriptionStatus == SubscriptionStatus.premium ||
      subscriptionStatus == SubscriptionStatus.trial;

  /// Create a copy with updated fields
  UserEntity copyWith({
    String? id,
    String? email,
    String? displayName,
    String? photoUrl,
    UserRole? role,
    SubscriptionStatus? subscriptionStatus,
    DateTime? createdAt,
    DateTime? lastLoginAt,
    UserProgress? progress,
    bool? isEmailVerified,
  }) {
    return UserEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      role: role ?? this.role,
      subscriptionStatus: subscriptionStatus ?? this.subscriptionStatus,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      progress: progress ?? this.progress,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
    );
  }

  @override
  List<Object?> get props => [
    id,
    email,
    displayName,
    photoUrl,
    role,
    subscriptionStatus,
    createdAt,
    lastLoginAt,
    progress,
    isEmailVerified,
  ];
}

/// User roles enum
enum UserRole {
  student('student'),
  teacher('teacher'),
  admin('admin');

  final String value;
  const UserRole(this.value);

  static UserRole fromString(String value) {
    return UserRole.values.firstWhere(
      (role) => role.value == value,
      orElse: () => UserRole.student,
    );
  }
}

/// Subscription status enum
enum SubscriptionStatus {
  free('free'),
  trial('trial'),
  premium('premium'),
  expired('expired');

  final String value;
  const SubscriptionStatus(this.value);

  static SubscriptionStatus fromString(String value) {
    return SubscriptionStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => SubscriptionStatus.free,
    );
  }
}

/// User progress tracking
class UserProgress extends Equatable {
  final int lessonsCompleted;
  final int quizzesTaken;
  final int totalScore;
  final int streak;
  final List<String> completedLessonIds;
  final List<String> bookmarkedLessonIds;
  final Map<String, int> categoryProgress;

  const UserProgress({
    this.lessonsCompleted = 0,
    this.quizzesTaken = 0,
    this.totalScore = 0,
    this.streak = 0,
    this.completedLessonIds = const [],
    this.bookmarkedLessonIds = const [],
    this.categoryProgress = const {},
  });

  double get averageScore => quizzesTaken > 0 ? totalScore / quizzesTaken : 0.0;

  @override
  List<Object?> get props => [
    lessonsCompleted,
    quizzesTaken,
    totalScore,
    streak,
    completedLessonIds,
    bookmarkedLessonIds,
    categoryProgress,
  ];
}
