import 'package:equatable/equatable.dart';
import '../../domain/entities/classroom_entity.dart';
import '../../domain/entities/announcement_entity.dart';
import '../../domain/entities/attendance_entity.dart';

/// Classroom BLoC State
class ClassroomState extends Equatable {
  /// Classrooms the user is teaching
  final List<ClassroomEntity> teachingClassrooms;

  /// Classrooms the user is enrolled in
  final List<ClassroomEntity> enrolledClassrooms;

  /// Currently selected classroom (for detail view)
  final ClassroomEntity? currentClassroom;

  /// Members of the current classroom
  final List<ClassroomMemberEntity> members;

  /// Teachers of the current classroom
  final List<ClassroomMemberEntity> teachers;

  /// Students of the current classroom
  final List<ClassroomMemberEntity> students;

  /// Announcements in the current classroom
  final List<AnnouncementEntity> announcements;

  /// Pinned announcements (shown at top)
  final List<AnnouncementEntity> pinnedAnnouncements;

  /// Active live class meeting ID for current classroom
  final String? activeMeetingId;

  /// Attendance summary for current classroom
  final AttendanceSummary? attendanceSummary;

  /// Preview of classroom when joining (before confirming)
  final ClassroomEntity? previewClassroom;

  /// Loading states
  final ClassroomLoadingState loadingState;

  /// Error message
  final String? errorMessage;

  /// Success message (for toasts/snackbars)
  final String? successMessage;

  /// Invite code operation status
  final InviteCodeState inviteCodeState;

  /// New invite code (after generation)
  final String? generatedInviteCode;

  const ClassroomState({
    this.teachingClassrooms = const [],
    this.enrolledClassrooms = const [],
    this.currentClassroom,
    this.members = const [],
    this.teachers = const [],
    this.students = const [],
    this.announcements = const [],
    this.pinnedAnnouncements = const [],
    this.activeMeetingId,
    this.attendanceSummary,
    this.previewClassroom,
    this.loadingState = ClassroomLoadingState.initial,
    this.errorMessage,
    this.successMessage,
    this.inviteCodeState = InviteCodeState.idle,
    this.generatedInviteCode,
  });

  /// Initial state
  factory ClassroomState.initial() => const ClassroomState();

  /// Convenient getters
  bool get isLoading =>
      loadingState == ClassroomLoadingState.loading ||
      loadingState == ClassroomLoadingState.loadingClassrooms;

  bool get hasError => errorMessage != null;

  bool get hasCurrentClassroom => currentClassroom != null;

  bool get hasActiveMeeting => activeMeetingId != null;

  List<ClassroomEntity> get allClassrooms => [
    ...teachingClassrooms,
    ...enrolledClassrooms,
  ];

  int get totalClassroomsCount =>
      teachingClassrooms.length + enrolledClassrooms.length;

  int get totalMembersCount => members.length;

  int get totalTeachersCount => teachers.length;

  int get totalStudentsCount => students.length;

  /// Check if user is a teacher in current classroom
  bool isTeacher(String odId) {
    return currentClassroom?.teacherId == odId ||
        teachers.any((m) => m.odId == odId);
  }

  /// Check if user is enrolled in current classroom
  bool isEnrolled(String odId) {
    return members.any((m) => m.odId == odId);
  }

  /// Get announcements sorted by pinned first, then by date
  List<AnnouncementEntity> get sortedAnnouncements {
    final pinned = announcements.where((a) => a.isPinned).toList();
    final unpinned = announcements.where((a) => !a.isPinned).toList();

    pinned.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    unpinned.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return [...pinned, ...unpinned];
  }

  /// Copy with method
  ClassroomState copyWith({
    List<ClassroomEntity>? teachingClassrooms,
    List<ClassroomEntity>? enrolledClassrooms,
    ClassroomEntity? currentClassroom,
    bool clearCurrentClassroom = false,
    List<ClassroomMemberEntity>? members,
    List<ClassroomMemberEntity>? teachers,
    List<ClassroomMemberEntity>? students,
    List<AnnouncementEntity>? announcements,
    List<AnnouncementEntity>? pinnedAnnouncements,
    String? activeMeetingId,
    bool clearActiveMeetingId = false,
    AttendanceSummary? attendanceSummary,
    ClassroomEntity? previewClassroom,
    bool clearPreviewClassroom = false,
    ClassroomLoadingState? loadingState,
    String? errorMessage,
    bool clearError = false,
    String? successMessage,
    bool clearSuccessMessage = false,
    InviteCodeState? inviteCodeState,
    String? generatedInviteCode,
    bool clearGeneratedInviteCode = false,
  }) {
    return ClassroomState(
      teachingClassrooms: teachingClassrooms ?? this.teachingClassrooms,
      enrolledClassrooms: enrolledClassrooms ?? this.enrolledClassrooms,
      currentClassroom: clearCurrentClassroom
          ? null
          : (currentClassroom ?? this.currentClassroom),
      members: members ?? this.members,
      teachers: teachers ?? this.teachers,
      students: students ?? this.students,
      announcements: announcements ?? this.announcements,
      pinnedAnnouncements: pinnedAnnouncements ?? this.pinnedAnnouncements,
      activeMeetingId: clearActiveMeetingId
          ? null
          : (activeMeetingId ?? this.activeMeetingId),
      attendanceSummary: attendanceSummary ?? this.attendanceSummary,
      previewClassroom: clearPreviewClassroom
          ? null
          : (previewClassroom ?? this.previewClassroom),
      loadingState: loadingState ?? this.loadingState,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      successMessage: clearSuccessMessage
          ? null
          : (successMessage ?? this.successMessage),
      inviteCodeState: inviteCodeState ?? this.inviteCodeState,
      generatedInviteCode: clearGeneratedInviteCode
          ? null
          : (generatedInviteCode ?? this.generatedInviteCode),
    );
  }

  @override
  List<Object?> get props => [
    teachingClassrooms,
    enrolledClassrooms,
    currentClassroom,
    members,
    teachers,
    students,
    announcements,
    pinnedAnnouncements,
    activeMeetingId,
    attendanceSummary,
    previewClassroom,
    loadingState,
    errorMessage,
    successMessage,
    inviteCodeState,
    generatedInviteCode,
  ];
}

/// Loading state enum
enum ClassroomLoadingState {
  initial,
  loading,
  loadingClassrooms,
  loadingMembers,
  loadingAnnouncements,
  creatingClassroom,
  joiningClassroom,
  leavingClassroom,
  updatingClassroom,
  deletingClassroom,
  startingLiveClass,
  endingLiveClass,
  generatingInvite,
  postingAnnouncement,
  loaded,
  error,
}

/// Invite code operation state
enum InviteCodeState { idle, generating, generated, revoking, revoked, error }
