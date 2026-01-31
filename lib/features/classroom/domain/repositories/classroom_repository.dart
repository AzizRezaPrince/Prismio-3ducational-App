import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/classroom_entity.dart';
import '../entities/announcement_entity.dart';
import '../entities/attendance_entity.dart';

/// Repository interface for Classroom feature (like Google Classroom)
abstract class ClassroomRepository {
  // ============ CLASSROOM CRUD ============

  /// Create a new classroom
  Future<Either<Failure, ClassroomEntity>> createClassroom({
    required String title,
    required String description,
    required String subject,
    String? section,
    String? room,
    required String teacherId,
    required String teacherName,
    String? teacherPhotoUrl,
    String? coverImageUrl,
    String? themeColor,
  });

  /// Update classroom details
  Future<Either<Failure, ClassroomEntity>> updateClassroom(
    ClassroomEntity classroom,
  );

  /// Delete a classroom (permanently)
  Future<Either<Failure, void>> deleteClassroom(String classroomId);

  /// Archive a classroom (soft delete)
  Future<Either<Failure, ClassroomEntity>> archiveClassroom(
    String classroomId, {
    bool archive = true,
  });

  /// Get classroom by ID
  Future<Either<Failure, ClassroomEntity>> getClassroom(String classroomId);

  /// Get classroom by join code
  Future<Either<Failure, ClassroomEntity>> getClassroomByCode(String code);

  // ============ CLASSROOM QUERIES ============

  /// Get all classrooms the user teaches (owner or co-teacher)
  Future<Either<Failure, List<ClassroomEntity>>> getTeachingClassrooms(
    String teacherId, {
    bool includeArchived = false,
  });

  /// Get all classrooms the user is enrolled in as a student
  Future<Either<Failure, List<ClassroomEntity>>> getEnrolledClassrooms(
    String studentId, {
    bool includeArchived = false,
  });

  /// Get all classrooms for a user (teaching + enrolled)
  Future<Either<Failure, List<ClassroomEntity>>> getAllUserClassrooms(
    String odId, {
    bool includeArchived = false,
  });

  // ============ MEMBERSHIP ============

  /// Generate a new invite code for a classroom
  Future<Either<Failure, String>> generateInviteCode(
    String classroomId, {
    DateTime? expiresAt,
    int? usageLimit,
  });

  /// Revoke/disable an invite code
  Future<Either<Failure, void>> revokeInviteCode(String classroomId);

  /// Join a classroom using an invite code
  Future<Either<Failure, ClassroomMemberEntity>> joinClassroom({
    required String code,
    required String odId,
    required String userName,
    required String userEmail,
    String? userPhotoUrl,
  });

  /// Leave a classroom (for students)
  Future<Either<Failure, void>> leaveClassroom({
    required String classroomId,
    required String odId,
  });

  /// Remove a member from classroom (for teachers)
  Future<Either<Failure, void>> removeMember({
    required String classroomId,
    required String memberId,
  });

  /// Add a co-teacher to classroom
  Future<Either<Failure, ClassroomMemberEntity>> addCoTeacher({
    required String classroomId,
    required String odId,
    required String userName,
    required String userEmail,
    String? userPhotoUrl,
  });

  /// Get all members of a classroom
  Future<Either<Failure, List<ClassroomMemberEntity>>> getMembers(
    String classroomId, {
    ClassroomMemberRole? role,
    int limit = 50,
  });

  /// Get a specific member
  Future<Either<Failure, ClassroomMemberEntity>> getMember({
    required String classroomId,
    required String odId,
  });

  /// Update member progress (completed lessons, quizzes)
  Future<Either<Failure, ClassroomMemberEntity>> updateMemberProgress({
    required String classroomId,
    required String odId,
    List<String>? completedLessons,
    List<String>? completedQuizzes,
    double? averageQuizScore,
  });

  // ============ CONTENT MANAGEMENT ============

  /// Attach content to classroom
  Future<Either<Failure, ClassroomEntity>> attachContent({
    required String classroomId,
    List<String>? lessonIds,
    List<String>? modelIds,
    List<String>? quizIds,
    List<String>? audioTextbookIds,
  });

  /// Detach content from classroom
  Future<Either<Failure, ClassroomEntity>> detachContent({
    required String classroomId,
    List<String>? lessonIds,
    List<String>? modelIds,
    List<String>? quizIds,
    List<String>? audioTextbookIds,
  });

  // ============ ANNOUNCEMENTS ============

  /// Create an announcement
  Future<Either<Failure, AnnouncementEntity>> createAnnouncement({
    required String classroomId,
    required String authorId,
    required String authorName,
    String? authorPhotoUrl,
    required AnnouncementAuthorRole authorRole,
    required String content,
    List<AnnouncementAttachment>? attachments,
    DateTime? scheduledFor,
  });

  /// Update an announcement
  Future<Either<Failure, AnnouncementEntity>> updateAnnouncement(
    AnnouncementEntity announcement,
  );

  /// Delete an announcement
  Future<Either<Failure, void>> deleteAnnouncement({
    required String classroomId,
    required String announcementId,
  });

  /// Get announcements for a classroom
  Future<Either<Failure, List<AnnouncementEntity>>> getAnnouncements(
    String classroomId, {
    int limit = 20,
    String? lastAnnouncementId,
  });

  /// Pin/unpin an announcement
  Future<Either<Failure, AnnouncementEntity>> toggleAnnouncementPin({
    required String classroomId,
    required String announcementId,
    required bool isPinned,
  });

  // ============ ANNOUNCEMENT COMMENTS ============

  /// Add a comment to an announcement
  Future<Either<Failure, AnnouncementComment>> addComment({
    required String classroomId,
    required String announcementId,
    required String authorId,
    required String authorName,
    String? authorPhotoUrl,
    required String content,
  });

  /// Get comments for an announcement
  Future<Either<Failure, List<AnnouncementComment>>> getComments({
    required String classroomId,
    required String announcementId,
    int limit = 50,
  });

  /// Delete a comment
  Future<Either<Failure, void>> deleteComment({
    required String classroomId,
    required String announcementId,
    required String commentId,
  });

  // ============ MEETING INTEGRATION ============

  /// Get or create the persistent meeting room for a classroom
  Future<Either<Failure, String>> getOrCreateMeetingRoom(String classroomId);

  /// Start a live class (classroom meeting)
  Future<Either<Failure, String>> startLiveClass({
    required String classroomId,
    required String hostId,
    required String hostName,
    String? hostPhotoUrl,
    String? topic,
  });

  /// End a live class
  Future<Either<Failure, void>> endLiveClass(String classroomId);

  /// Check if classroom has an active meeting
  Future<Either<Failure, bool>> isClassroomLive(String classroomId);

  // ============ ATTENDANCE ============

  /// Record attendance for a student joining a meeting
  Future<Either<Failure, AttendanceEntity>> recordJoin({
    required String meetingId,
    required String classroomId,
    required String odId,
    required String userName,
    String? userPhotoUrl,
    required DateTime meetingStartTime,
    required int lateThresholdMinutes,
  });

  /// Record attendance for a student leaving a meeting
  Future<Either<Failure, AttendanceEntity>> recordLeave({
    required String meetingId,
    required String odId,
  });

  /// Get attendance for a meeting
  Future<Either<Failure, List<AttendanceEntity>>> getMeetingAttendance(
    String meetingId,
  );

  /// Get attendance history for a student in a classroom
  Future<Either<Failure, List<AttendanceEntity>>> getStudentAttendance({
    required String classroomId,
    required String odId,
  });

  /// Get attendance summary for all students in a classroom
  Future<Either<Failure, List<AttendanceSummary>>>
  getClassroomAttendanceSummary(String classroomId);

  /// Update attendance manually (teacher override)
  Future<Either<Failure, AttendanceEntity>> updateAttendance({
    required String attendanceId,
    AttendanceStatus? status,
    String? notes,
  });

  // ============ SETTINGS ============

  /// Update classroom settings
  Future<Either<Failure, ClassroomEntity>> updateSettings({
    required String classroomId,
    required ClassroomSettings settings,
  });

  // ============ REAL-TIME STREAMS ============

  /// Stream classroom updates
  Stream<ClassroomEntity> streamClassroom(String classroomId);

  /// Stream classroom members
  Stream<List<ClassroomMemberEntity>> streamMembers(String classroomId);

  /// Stream announcements
  Stream<List<AnnouncementEntity>> streamAnnouncements(String classroomId);

  /// Stream attendance for a meeting
  Stream<List<AttendanceEntity>> streamAttendance(String meetingId);
}
