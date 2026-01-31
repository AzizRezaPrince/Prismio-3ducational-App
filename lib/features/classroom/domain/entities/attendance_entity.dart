import 'package:equatable/equatable.dart';

/// Attendance status for a meeting
enum AttendanceStatus {
  present('present'),
  late('late'),
  absent('absent'),
  excused('excused');

  final String value;
  const AttendanceStatus(this.value);

  static AttendanceStatus fromString(String value) {
    return AttendanceStatus.values.firstWhere(
      (e) => e.value == value,
      orElse: () => AttendanceStatus.absent,
    );
  }

  String get displayName {
    switch (this) {
      case AttendanceStatus.present:
        return 'Present';
      case AttendanceStatus.late:
        return 'Late';
      case AttendanceStatus.absent:
        return 'Absent';
      case AttendanceStatus.excused:
        return 'Excused';
    }
  }
}

/// Who recorded the attendance
enum AttendanceRecordedBy {
  system('system'),
  manual('manual');

  final String value;
  const AttendanceRecordedBy(this.value);

  static AttendanceRecordedBy fromString(String value) {
    return AttendanceRecordedBy.values.firstWhere(
      (e) => e.value == value,
      orElse: () => AttendanceRecordedBy.system,
    );
  }
}

/// Attendance record for a meeting
class AttendanceEntity extends Equatable {
  final String id; // {meetingId}_{odId}
  final String meetingId;
  final String? classroomId;
  final String odId;
  final String userName;
  final String? userPhotoUrl;

  // Timing
  final DateTime? joinedAt;
  final DateTime? leftAt;
  final int totalMinutes;

  // Status
  final AttendanceStatus status;
  final int? lateByMinutes;

  // Engagement metrics
  final int messagesCount;
  final int handRaisedCount;
  final bool participatedInPoll;

  // Recording info
  final AttendanceRecordedBy recordedBy;
  final String? notes; // Teacher notes

  // Join/leave history for reconnections
  final List<AttendanceSession> sessions;

  const AttendanceEntity({
    required this.id,
    required this.meetingId,
    this.classroomId,
    required this.odId,
    required this.userName,
    this.userPhotoUrl,
    this.joinedAt,
    this.leftAt,
    this.totalMinutes = 0,
    this.status = AttendanceStatus.absent,
    this.lateByMinutes,
    this.messagesCount = 0,
    this.handRaisedCount = 0,
    this.participatedInPoll = false,
    this.recordedBy = AttendanceRecordedBy.system,
    this.notes,
    this.sessions = const [],
  });

  /// Check if student is currently in the meeting
  bool get isCurrentlyPresent => joinedAt != null && leftAt == null;

  /// Calculate attendance duration from sessions
  int get calculatedTotalMinutes {
    int total = 0;
    for (final session in sessions) {
      if (session.leftAt != null) {
        total += session.leftAt!.difference(session.joinedAt).inMinutes;
      } else {
        // Still in meeting
        total += DateTime.now().difference(session.joinedAt).inMinutes;
      }
    }
    return total;
  }

  AttendanceEntity copyWith({
    String? id,
    String? meetingId,
    String? classroomId,
    String? odId,
    String? userName,
    String? userPhotoUrl,
    DateTime? joinedAt,
    DateTime? leftAt,
    int? totalMinutes,
    AttendanceStatus? status,
    int? lateByMinutes,
    int? messagesCount,
    int? handRaisedCount,
    bool? participatedInPoll,
    AttendanceRecordedBy? recordedBy,
    String? notes,
    List<AttendanceSession>? sessions,
  }) {
    return AttendanceEntity(
      id: id ?? this.id,
      meetingId: meetingId ?? this.meetingId,
      classroomId: classroomId ?? this.classroomId,
      odId: odId ?? this.odId,
      userName: userName ?? this.userName,
      userPhotoUrl: userPhotoUrl ?? this.userPhotoUrl,
      joinedAt: joinedAt ?? this.joinedAt,
      leftAt: leftAt ?? this.leftAt,
      totalMinutes: totalMinutes ?? this.totalMinutes,
      status: status ?? this.status,
      lateByMinutes: lateByMinutes ?? this.lateByMinutes,
      messagesCount: messagesCount ?? this.messagesCount,
      handRaisedCount: handRaisedCount ?? this.handRaisedCount,
      participatedInPoll: participatedInPoll ?? this.participatedInPoll,
      recordedBy: recordedBy ?? this.recordedBy,
      notes: notes ?? this.notes,
      sessions: sessions ?? this.sessions,
    );
  }

  @override
  List<Object?> get props => [
    id,
    meetingId,
    classroomId,
    odId,
    userName,
    userPhotoUrl,
    joinedAt,
    leftAt,
    totalMinutes,
    status,
    lateByMinutes,
    messagesCount,
    handRaisedCount,
    participatedInPoll,
    recordedBy,
    notes,
    sessions,
  ];
}

/// A single session within an attendance record (for reconnections)
class AttendanceSession extends Equatable {
  final DateTime joinedAt;
  final DateTime? leftAt;
  final String? disconnectReason; // 'left', 'disconnected', 'kicked'

  const AttendanceSession({
    required this.joinedAt,
    this.leftAt,
    this.disconnectReason,
  });

  int get durationMinutes {
    final end = leftAt ?? DateTime.now();
    return end.difference(joinedAt).inMinutes;
  }

  Map<String, dynamic> toMap() {
    return {
      'joinedAt': joinedAt.toIso8601String(),
      'leftAt': leftAt?.toIso8601String(),
      'disconnectReason': disconnectReason,
    };
  }

  factory AttendanceSession.fromMap(Map<String, dynamic> map) {
    return AttendanceSession(
      joinedAt: DateTime.parse(map['joinedAt']),
      leftAt: map['leftAt'] != null ? DateTime.parse(map['leftAt']) : null,
      disconnectReason: map['disconnectReason'],
    );
  }

  @override
  List<Object?> get props => [joinedAt, leftAt, disconnectReason];
}

/// Summary of attendance for a classroom
class AttendanceSummary extends Equatable {
  final String classroomId;
  final String odId;
  final String userName;
  final int totalMeetings;
  final int attendedMeetings;
  final int lateMeetings;
  final int absentMeetings;
  final int excusedMeetings;
  final int totalMinutesAttended;
  final double attendancePercentage;

  const AttendanceSummary({
    required this.classroomId,
    required this.odId,
    required this.userName,
    this.totalMeetings = 0,
    this.attendedMeetings = 0,
    this.lateMeetings = 0,
    this.absentMeetings = 0,
    this.excusedMeetings = 0,
    this.totalMinutesAttended = 0,
    this.attendancePercentage = 0.0,
  });

  @override
  List<Object?> get props => [
    classroomId,
    odId,
    userName,
    totalMeetings,
    attendedMeetings,
    lateMeetings,
    absentMeetings,
    excusedMeetings,
    totalMinutesAttended,
    attendancePercentage,
  ];
}
