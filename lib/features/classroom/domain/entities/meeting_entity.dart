enum MeetingStatus {
  live,
  scheduled,
  ended,
  cancelled,
}

class MeetingEntity {
  final String id;
  final String title;
  final String description;
  final String hostName;
  final String? hostPhotoUrl;
  final DateTime scheduledStartTime;
  final int durationMinutes;
  final String formattedDuration;
  final String? lessonId;
  final String? lessonTitle;
  final String? modelId;
  final String? modelTitle;
  final bool canJoin;
  final bool isLive;
  final MeetingStatus status;
  final String timeUntilStart;
  final String meetingLink;
  final bool isRecordingEnabled;
  final bool isChatEnabled;
  final bool isScreenShareEnabled;

  MeetingEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.hostName,
    this.hostPhotoUrl,
    required this.scheduledStartTime,
    required this.durationMinutes,
    required this.formattedDuration,
    this.lessonId,
    this.lessonTitle,
    this.modelId,
    this.modelTitle,
    required this.canJoin,
    required this.isLive,
    required this.status,
    required this.timeUntilStart,
    required this.meetingLink,
    required this.isRecordingEnabled,
    required this.isChatEnabled,
    required this.isScreenShareEnabled,
  });
}
