import 'package:equatable/equatable.dart';
import '../../domain/entities/classroom_entity.dart';
import '../../domain/entities/announcement_entity.dart';

/// Classroom BLoC Events
abstract class ClassroomEvent extends Equatable {
  const ClassroomEvent();

  @override
  List<Object?> get props => [];
}

// ============ LOADING EVENTS ============

/// Load a single classroom by ID
class ClassroomLoadRequested extends ClassroomEvent {
  final String classroomId;

  const ClassroomLoadRequested({required this.classroomId});

  @override
  List<Object?> get props => [classroomId];
}

/// Load all classrooms the user teaches
class ClassroomTeachingLoadRequested extends ClassroomEvent {
  final String teacherId;
  final bool includeArchived;

  const ClassroomTeachingLoadRequested({
    required this.teacherId,
    this.includeArchived = false,
  });

  @override
  List<Object?> get props => [teacherId, includeArchived];
}

/// Load all classrooms the user is enrolled in
class ClassroomEnrolledLoadRequested extends ClassroomEvent {
  final String studentId;
  final bool includeArchived;

  const ClassroomEnrolledLoadRequested({
    required this.studentId,
    this.includeArchived = false,
  });

  @override
  List<Object?> get props => [studentId, includeArchived];
}

/// Load all user's classrooms (teaching + enrolled)
class ClassroomAllLoadRequested extends ClassroomEvent {
  final String odId;
  final bool includeArchived;

  const ClassroomAllLoadRequested({
    required this.odId,
    this.includeArchived = false,
  });

  @override
  List<Object?> get props => [odId, includeArchived];
}

// ============ CRUD EVENTS ============

/// Create a new classroom
class ClassroomCreateRequested extends ClassroomEvent {
  final String title;
  final String description;
  final String subject;
  final String? section;
  final String? room;
  final String teacherId;
  final String teacherName;
  final String? teacherPhotoUrl;
  final String? coverImageUrl;
  final String? themeColor;

  const ClassroomCreateRequested({
    required this.title,
    required this.description,
    required this.subject,
    this.section,
    this.room,
    required this.teacherId,
    required this.teacherName,
    this.teacherPhotoUrl,
    this.coverImageUrl,
    this.themeColor,
  });

  @override
  List<Object?> get props => [
    title,
    description,
    subject,
    section,
    room,
    teacherId,
    teacherName,
    coverImageUrl,
    themeColor,
  ];
}

/// Update a classroom
class ClassroomUpdateRequested extends ClassroomEvent {
  final ClassroomEntity classroom;

  const ClassroomUpdateRequested({required this.classroom});

  @override
  List<Object?> get props => [classroom];
}

/// Delete a classroom
class ClassroomDeleteRequested extends ClassroomEvent {
  final String classroomId;

  const ClassroomDeleteRequested({required this.classroomId});

  @override
  List<Object?> get props => [classroomId];
}

/// Archive/unarchive a classroom
class ClassroomArchiveRequested extends ClassroomEvent {
  final String classroomId;
  final bool archive;

  const ClassroomArchiveRequested({
    required this.classroomId,
    this.archive = true,
  });

  @override
  List<Object?> get props => [classroomId, archive];
}

// ============ MEMBERSHIP EVENTS ============

/// Join a classroom using code
class ClassroomJoinRequested extends ClassroomEvent {
  final String code;
  final String odId;
  final String userName;
  final String userEmail;
  final String? userPhotoUrl;

  const ClassroomJoinRequested({
    required this.code,
    required this.odId,
    required this.userName,
    required this.userEmail,
    this.userPhotoUrl,
  });

  @override
  List<Object?> get props => [code, odId, userName, userEmail];
}

/// Preview a classroom before joining (get by code)
class ClassroomPreviewRequested extends ClassroomEvent {
  final String code;

  const ClassroomPreviewRequested({required this.code});

  @override
  List<Object?> get props => [code];
}

/// Leave a classroom
class ClassroomLeaveRequested extends ClassroomEvent {
  final String classroomId;
  final String odId;

  const ClassroomLeaveRequested({
    required this.classroomId,
    required this.odId,
  });

  @override
  List<Object?> get props => [classroomId, odId];
}

/// Remove a member from classroom
class ClassroomRemoveMemberRequested extends ClassroomEvent {
  final String classroomId;
  final String memberId;

  const ClassroomRemoveMemberRequested({
    required this.classroomId,
    required this.memberId,
  });

  @override
  List<Object?> get props => [classroomId, memberId];
}

/// Generate new invite code
class ClassroomInviteGenerateRequested extends ClassroomEvent {
  final String classroomId;
  final DateTime? expiresAt;
  final int? usageLimit;

  const ClassroomInviteGenerateRequested({
    required this.classroomId,
    this.expiresAt,
    this.usageLimit,
  });

  @override
  List<Object?> get props => [classroomId, expiresAt, usageLimit];
}

/// Revoke invite code
class ClassroomInviteRevokeRequested extends ClassroomEvent {
  final String classroomId;

  const ClassroomInviteRevokeRequested({required this.classroomId});

  @override
  List<Object?> get props => [classroomId];
}

/// Load classroom members
class ClassroomMembersLoadRequested extends ClassroomEvent {
  final String classroomId;
  final ClassroomMemberRole? role;

  const ClassroomMembersLoadRequested({required this.classroomId, this.role});

  @override
  List<Object?> get props => [classroomId, role];
}

// ============ CONTENT EVENTS ============

/// Attach content to classroom
class ClassroomAttachContentRequested extends ClassroomEvent {
  final String classroomId;
  final List<String>? lessonIds;
  final List<String>? modelIds;
  final List<String>? quizIds;
  final List<String>? audioTextbookIds;

  const ClassroomAttachContentRequested({
    required this.classroomId,
    this.lessonIds,
    this.modelIds,
    this.quizIds,
    this.audioTextbookIds,
  });

  @override
  List<Object?> get props => [
    classroomId,
    lessonIds,
    modelIds,
    quizIds,
    audioTextbookIds,
  ];
}

/// Detach content from classroom
class ClassroomDetachContentRequested extends ClassroomEvent {
  final String classroomId;
  final List<String>? lessonIds;
  final List<String>? modelIds;
  final List<String>? quizIds;
  final List<String>? audioTextbookIds;

  const ClassroomDetachContentRequested({
    required this.classroomId,
    this.lessonIds,
    this.modelIds,
    this.quizIds,
    this.audioTextbookIds,
  });

  @override
  List<Object?> get props => [
    classroomId,
    lessonIds,
    modelIds,
    quizIds,
    audioTextbookIds,
  ];
}

// ============ ANNOUNCEMENT EVENTS ============

/// Load announcements for a classroom
class ClassroomAnnouncementsLoadRequested extends ClassroomEvent {
  final String classroomId;
  final bool refresh;

  const ClassroomAnnouncementsLoadRequested({
    required this.classroomId,
    this.refresh = false,
  });

  @override
  List<Object?> get props => [classroomId, refresh];
}

/// Create an announcement
class ClassroomAnnouncementCreateRequested extends ClassroomEvent {
  final String classroomId;
  final String authorId;
  final String authorName;
  final String? authorPhotoUrl;
  final AnnouncementAuthorRole authorRole;
  final String content;
  final List<AnnouncementAttachment>? attachments;
  final DateTime? scheduledFor;

  const ClassroomAnnouncementCreateRequested({
    required this.classroomId,
    required this.authorId,
    required this.authorName,
    this.authorPhotoUrl,
    required this.authorRole,
    required this.content,
    this.attachments,
    this.scheduledFor,
  });

  @override
  List<Object?> get props => [
    classroomId,
    authorId,
    authorName,
    authorRole,
    content,
    attachments,
    scheduledFor,
  ];
}

/// Update an announcement
class ClassroomAnnouncementUpdateRequested extends ClassroomEvent {
  final AnnouncementEntity announcement;

  const ClassroomAnnouncementUpdateRequested({required this.announcement});

  @override
  List<Object?> get props => [announcement];
}

/// Delete an announcement
class ClassroomAnnouncementDeleteRequested extends ClassroomEvent {
  final String classroomId;
  final String announcementId;

  const ClassroomAnnouncementDeleteRequested({
    required this.classroomId,
    required this.announcementId,
  });

  @override
  List<Object?> get props => [classroomId, announcementId];
}

/// Toggle announcement pin status
class ClassroomAnnouncementPinToggled extends ClassroomEvent {
  final String classroomId;
  final String announcementId;
  final bool isPinned;

  const ClassroomAnnouncementPinToggled({
    required this.classroomId,
    required this.announcementId,
    required this.isPinned,
  });

  @override
  List<Object?> get props => [classroomId, announcementId, isPinned];
}

// ============ MEETING EVENTS ============

/// Start a live class for the classroom
class ClassroomLiveClassStartRequested extends ClassroomEvent {
  final String classroomId;
  final String hostId;
  final String hostName;
  final String? hostPhotoUrl;
  final String? topic;

  const ClassroomLiveClassStartRequested({
    required this.classroomId,
    required this.hostId,
    required this.hostName,
    this.hostPhotoUrl,
    this.topic,
  });

  @override
  List<Object?> get props => [classroomId, hostId, hostName, topic];
}

/// End a live class
class ClassroomLiveClassEndRequested extends ClassroomEvent {
  final String classroomId;

  const ClassroomLiveClassEndRequested({required this.classroomId});

  @override
  List<Object?> get props => [classroomId];
}

// ============ SETTINGS EVENTS ============

/// Update classroom settings
class ClassroomSettingsUpdateRequested extends ClassroomEvent {
  final String classroomId;
  final ClassroomSettings settings;

  const ClassroomSettingsUpdateRequested({
    required this.classroomId,
    required this.settings,
  });

  @override
  List<Object?> get props => [classroomId, settings];
}

// ============ UTILITY EVENTS ============

/// Clear current state
class ClassroomClearRequested extends ClassroomEvent {
  const ClassroomClearRequested();
}

/// Clear errors
class ClassroomErrorCleared extends ClassroomEvent {
  const ClassroomErrorCleared();
}
