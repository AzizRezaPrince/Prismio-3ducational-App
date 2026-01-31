import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/user_entity.dart';

/// User model for Firestore serialization
class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.email,
    required super.displayName,
    super.photoUrl,
    super.role,
    super.subscriptionStatus,
    required super.createdAt,
    super.lastLoginAt,
    super.progress,
    super.isEmailVerified,
  });

  /// Create from Firestore document
  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      id: doc.id,
      email: data['email'] ?? '',
      displayName: data['displayName'] ?? '',
      photoUrl: data['photoUrl'],
      role: UserRole.fromString(data['role'] ?? 'student'),
      subscriptionStatus: SubscriptionStatus.fromString(
        data['subscriptionStatus'] ?? 'free',
      ),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      lastLoginAt: (data['lastLoginAt'] as Timestamp?)?.toDate(),
      progress: data['progress'] != null
          ? UserProgressModel.fromMap(data['progress'])
          : null,
    );
  }

  /// Create from Map
  factory UserModel.fromMap(Map<String, dynamic> map, {String? id}) {
    return UserModel(
      id: id ?? map['id'] ?? '',
      email: map['email'] ?? '',
      displayName: map['displayName'] ?? '',
      photoUrl: map['photoUrl'],
      role: UserRole.fromString(map['role'] ?? 'student'),
      subscriptionStatus: SubscriptionStatus.fromString(
        map['subscriptionStatus'] ?? 'free',
      ),
      createdAt: map['createdAt'] is Timestamp
          ? (map['createdAt'] as Timestamp).toDate()
          : DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
      lastLoginAt: map['lastLoginAt'] is Timestamp
          ? (map['lastLoginAt'] as Timestamp).toDate()
          : DateTime.tryParse(map['lastLoginAt'] ?? ''),
      progress: map['progress'] != null
          ? UserProgressModel.fromMap(map['progress'])
          : null,
    );
  }

  /// Create from entity
  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.id,
      email: entity.email,
      displayName: entity.displayName,
      photoUrl: entity.photoUrl,
      role: entity.role,
      subscriptionStatus: entity.subscriptionStatus,
      createdAt: entity.createdAt,
      lastLoginAt: entity.lastLoginAt,
      progress: entity.progress,
    );
  }

  /// Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'role': role.value,
      'subscriptionStatus': subscriptionStatus.value,
      'createdAt': Timestamp.fromDate(createdAt),
      'lastLoginAt': lastLoginAt != null
          ? Timestamp.fromDate(lastLoginAt!)
          : null,
      'progress': progress != null
          ? (progress as UserProgressModel).toMap()
          : null,
    };
  }

  /// Copy with updated fields
  @override
  UserModel copyWith({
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
    return UserModel(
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
}

/// User progress model
class UserProgressModel extends UserProgress {
  const UserProgressModel({
    super.lessonsCompleted,
    super.quizzesTaken,
    super.totalScore,
    super.streak,
    super.completedLessonIds,
    super.bookmarkedLessonIds,
    super.categoryProgress,
  });

  factory UserProgressModel.fromMap(Map<String, dynamic> map) {
    return UserProgressModel(
      lessonsCompleted: map['lessonsCompleted'] ?? 0,
      quizzesTaken: map['quizzesTaken'] ?? 0,
      totalScore: map['totalScore'] ?? 0,
      streak: map['streak'] ?? 0,
      completedLessonIds: List<String>.from(map['completedLessonIds'] ?? []),
      bookmarkedLessonIds: List<String>.from(map['bookmarkedLessonIds'] ?? []),
      categoryProgress: Map<String, int>.from(map['categoryProgress'] ?? {}),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'lessonsCompleted': lessonsCompleted,
      'quizzesTaken': quizzesTaken,
      'totalScore': totalScore,
      'streak': streak,
      'completedLessonIds': completedLessonIds,
      'bookmarkedLessonIds': bookmarkedLessonIds,
      'categoryProgress': categoryProgress,
    };
  }
}
