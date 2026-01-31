import 'package:equatable/equatable.dart';

/// Classroom settings for configuration
class ClassroomSettings extends Equatable {
  final bool allowStudentPosts;
  final bool allowStudentComments;
  final bool streamLocked;
  final bool meetingAutoRecord;
  final bool requireAttendance;
  final int lateThresholdMinutes;

  const ClassroomSettings({
    this.allowStudentPosts = false,
    this.allowStudentComments = true,
    this.streamLocked = false,
    this.meetingAutoRecord = false,
    this.requireAttendance = true,
    this.lateThresholdMinutes = 10,
  });

  ClassroomSettings copyWith({
    bool? allowStudentPosts,
    bool? allowStudentComments,
    bool? streamLocked,
    bool? meetingAutoRecord,
    bool? requireAttendance,
    int? lateThresholdMinutes,
  }) {
    return ClassroomSettings(
      allowStudentPosts: allowStudentPosts ?? this.allowStudentPosts,
      allowStudentComments: allowStudentComments ?? this.allowStudentComments,
      streamLocked: streamLocked ?? this.streamLocked,
      meetingAutoRecord: meetingAutoRecord ?? this.meetingAutoRecord,
      requireAttendance: requireAttendance ?? this.requireAttendance,
      lateThresholdMinutes: lateThresholdMinutes ?? this.lateThresholdMinutes,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'allowStudentPosts': allowStudentPosts,
      'allowStudentComments': allowStudentComments,
      'streamLocked': streamLocked,
      'meetingAutoRecord': meetingAutoRecord,
      'requireAttendance': requireAttendance,
      'lateThresholdMinutes': lateThresholdMinutes,
    };
  }

  factory ClassroomSettings.fromMap(Map<String, dynamic>? map) {
    if (map == null) return const ClassroomSettings();
    return ClassroomSettings(
      allowStudentPosts: map['allowStudentPosts'] ?? false,
      allowStudentComments: map['allowStudentComments'] ?? true,
      streamLocked: map['streamLocked'] ?? false,
      meetingAutoRecord: map['meetingAutoRecord'] ?? false,
      requireAttendance: map['requireAttendance'] ?? true,
      lateThresholdMinutes: map['lateThresholdMinutes'] ?? 10,
    );
  }

  @override
  List<Object?> get props => [
    allowStudentPosts,
    allowStudentComments,
    streamLocked,
    meetingAutoRecord,
    requireAttendance,
    lateThresholdMinutes,
  ];
}

/// Classroom entity - represents a course/class
class ClassroomEntity extends Equatable {
  final String id;
  final String code; // 6-char unique join code
  final String title;
  final String description;
  final String subject;
  final String? section;
  final String? room;

  // Owner/Creator
  final String teacherId;
  final String teacherName;
  final String? teacherPhotoUrl;

  // Co-teachers
  final List<String> coTeacherIds;

  // Settings
  final ClassroomSettings settings;

  // Theme/Appearance
  final String? coverImageUrl;
  final String? themeColor;

  // Linked Content
  final List<String> lessonIds;
  final List<String> modelIds;
  final List<String> audioTextbookIds;
  final List<String> quizIds;

  // Persistent Meeting Room
  final String? meetingRoomId;
  final String? meetingRoomPassword;

  // Stats
  final int studentCount;
  final int announcementCount;
  final int assignmentCount;

  // State
  final bool isArchived;
  final bool isLive; // Is there an active meeting?

  // Metadata
  final DateTime createdAt;
  final DateTime updatedAt;

  const ClassroomEntity({
    required this.id,
    required this.code,
    required this.title,
    required this.description,
    required this.subject,
    this.section,
    this.room,
    required this.teacherId,
    required this.teacherName,
    this.teacherPhotoUrl,
    this.coTeacherIds = const [],
    this.settings = const ClassroomSettings(),
    this.coverImageUrl,
    this.themeColor,
    this.lessonIds = const [],
    this.modelIds = const [],
    this.audioTextbookIds = const [],
    this.quizIds = const [],
    this.meetingRoomId,
    this.meetingRoomPassword,
    this.studentCount = 0,
    this.announcementCount = 0,
    this.assignmentCount = 0,
    this.isArchived = false,
    this.isLive = false,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Check if user is the primary teacher
  bool isOwner(String odId) => teacherId == odId;

  /// Check if user is a co-teacher
  bool isCoTeacher(String odId) => coTeacherIds.contains(odId);

  /// Check if user can manage this classroom
  bool canManage(String odId) => isOwner(odId) || isCoTeacher(odId);

  /// Get total content count
  int get totalContentCount =>
      lessonIds.length +
      modelIds.length +
      audioTextbookIds.length +
      quizIds.length;

  ClassroomEntity copyWith({
    String? id,
    String? code,
    String? title,
    String? description,
    String? subject,
    String? section,
    String? room,
    String? teacherId,
    String? teacherName,
    String? teacherPhotoUrl,
    List<String>? coTeacherIds,
    ClassroomSettings? settings,
    String? coverImageUrl,
    String? themeColor,
    List<String>? lessonIds,
    List<String>? modelIds,
    List<String>? audioTextbookIds,
    List<String>? quizIds,
    String? meetingRoomId,
    String? meetingRoomPassword,
    int? studentCount,
    int? announcementCount,
    int? assignmentCount,
    bool? isArchived,
    bool? isLive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ClassroomEntity(
      id: id ?? this.id,
      code: code ?? this.code,
      title: title ?? this.title,
      description: description ?? this.description,
      subject: subject ?? this.subject,
      section: section ?? this.section,
      room: room ?? this.room,
      teacherId: teacherId ?? this.teacherId,
      teacherName: teacherName ?? this.teacherName,
      teacherPhotoUrl: teacherPhotoUrl ?? this.teacherPhotoUrl,
      coTeacherIds: coTeacherIds ?? this.coTeacherIds,
      settings: settings ?? this.settings,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      themeColor: themeColor ?? this.themeColor,
      lessonIds: lessonIds ?? this.lessonIds,
      modelIds: modelIds ?? this.modelIds,
      audioTextbookIds: audioTextbookIds ?? this.audioTextbookIds,
      quizIds: quizIds ?? this.quizIds,
      meetingRoomId: meetingRoomId ?? this.meetingRoomId,
      meetingRoomPassword: meetingRoomPassword ?? this.meetingRoomPassword,
      studentCount: studentCount ?? this.studentCount,
      announcementCount: announcementCount ?? this.announcementCount,
      assignmentCount: assignmentCount ?? this.assignmentCount,
      isArchived: isArchived ?? this.isArchived,
      isLive: isLive ?? this.isLive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    code,
    title,
    description,
    subject,
    section,
    room,
    teacherId,
    teacherName,
    teacherPhotoUrl,
    coTeacherIds,
    settings,
    coverImageUrl,
    themeColor,
    lessonIds,
    modelIds,
    audioTextbookIds,
    quizIds,
    meetingRoomId,
    studentCount,
    announcementCount,
    assignmentCount,
    isArchived,
    isLive,
    createdAt,
    updatedAt,
  ];
}

/// Member role in a classroom
enum ClassroomMemberRole {
  teacher('teacher'),
  coTeacher('co_teacher'),
  student('student');

  final String value;
  const ClassroomMemberRole(this.value);

  static ClassroomMemberRole fromString(String value) {
    return ClassroomMemberRole.values.firstWhere(
      (e) => e.value == value,
      orElse: () => ClassroomMemberRole.student,
    );
  }

  bool get canManage => this == teacher || this == coTeacher;
}

/// Classroom member entity
class ClassroomMemberEntity extends Equatable {
  final String id; // {classroomId}_{odId}
  final String classroomId;
  final String odId;
  final String userName;
  final String userEmail;
  final String? userPhotoUrl;
  final ClassroomMemberRole role;

  // Enrollment
  final DateTime enrolledAt;
  final DateTime? lastAccessedAt;

  // Progress tracking
  final List<String> completedLessons;
  final List<String> completedQuizzes;
  final double? averageQuizScore;

  // Attendance summary
  final int totalMeetingsAttended;
  final int totalMeetingMinutes;

  final bool isActive;

  const ClassroomMemberEntity({
    required this.id,
    required this.classroomId,
    required this.odId,
    required this.userName,
    required this.userEmail,
    this.userPhotoUrl,
    required this.role,
    required this.enrolledAt,
    this.lastAccessedAt,
    this.completedLessons = const [],
    this.completedQuizzes = const [],
    this.averageQuizScore,
    this.totalMeetingsAttended = 0,
    this.totalMeetingMinutes = 0,
    this.isActive = true,
  });

  /// Calculate attendance percentage
  double getAttendancePercentage(int totalMeetings) {
    if (totalMeetings == 0) return 100.0;
    return (totalMeetingsAttended / totalMeetings) * 100;
  }

  ClassroomMemberEntity copyWith({
    String? id,
    String? classroomId,
    String? odId,
    String? userName,
    String? userEmail,
    String? userPhotoUrl,
    ClassroomMemberRole? role,
    DateTime? enrolledAt,
    DateTime? lastAccessedAt,
    List<String>? completedLessons,
    List<String>? completedQuizzes,
    double? averageQuizScore,
    int? totalMeetingsAttended,
    int? totalMeetingMinutes,
    bool? isActive,
  }) {
    return ClassroomMemberEntity(
      id: id ?? this.id,
      classroomId: classroomId ?? this.classroomId,
      odId: odId ?? this.odId,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      userPhotoUrl: userPhotoUrl ?? this.userPhotoUrl,
      role: role ?? this.role,
      enrolledAt: enrolledAt ?? this.enrolledAt,
      lastAccessedAt: lastAccessedAt ?? this.lastAccessedAt,
      completedLessons: completedLessons ?? this.completedLessons,
      completedQuizzes: completedQuizzes ?? this.completedQuizzes,
      averageQuizScore: averageQuizScore ?? this.averageQuizScore,
      totalMeetingsAttended:
          totalMeetingsAttended ?? this.totalMeetingsAttended,
      totalMeetingMinutes: totalMeetingMinutes ?? this.totalMeetingMinutes,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  List<Object?> get props => [
    id,
    classroomId,
    odId,
    userName,
    userEmail,
    userPhotoUrl,
    role,
    enrolledAt,
    lastAccessedAt,
    completedLessons,
    completedQuizzes,
    averageQuizScore,
    totalMeetingsAttended,
    totalMeetingMinutes,
    isActive,
  ];
}
