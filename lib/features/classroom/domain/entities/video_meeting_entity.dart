class VideoMeetingEntity {
  final String id;
  final String classroomId;
  final String title;
  final String? description;
  final DateTime startTime;
  final DateTime? endTime;
  final String meetingLink;
  final String status; // 'scheduled', 'active', 'ended'
  final List<ParticipantEntity> participants;
  final String instructorId;
  final String? recordingUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool allowScreenShare;
  final bool allowRecording;
  final bool enableChat;

  VideoMeetingEntity({
    required this.id,
    required this.classroomId,
    required this.title,
    this.description,
    required this.startTime,
    this.endTime,
    required this.meetingLink,
    required this.status,
    required this.participants,
    required this.instructorId,
    this.recordingUrl,
    required this.createdAt,
    required this.updatedAt,
    this.allowScreenShare = true,
    this.allowRecording = false,
    this.enableChat = true,
  });

  // Computed properties
  int get participantCount => participants.length;

  ParticipantEntity? getInstructor() {
    return participants
        .where((p) => p.userId == instructorId)
        .cast<ParticipantEntity?>()
        .firstWhere((p) => true, orElse: () => null);
  }
}

class ParticipantEntity {
  final String userId;
  final String userName;
  final String userRole; // 'instructor' or 'student'
  final DateTime joinedAt;
  final bool isActive;

  ParticipantEntity({
    required this.userId,
    required this.userName,
    required this.userRole,
    required this.joinedAt,
    this.isActive = true,
  });
}

class MeetingChatMessageEntity {
  final String id;
  final String meetingId;
  final String userId;
  final String userName;
  final String message;
  final DateTime timestamp;
  final bool isSystemMessage;

  MeetingChatMessageEntity({
    required this.id,
    required this.meetingId,
    required this.userId,
    required this.userName,
    required this.message,
    required this.timestamp,
    this.isSystemMessage = false,
  });
}