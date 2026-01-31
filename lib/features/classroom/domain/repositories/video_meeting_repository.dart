import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/video_meeting_entity.dart';

/// Repository interface for video meetings
abstract class VideoMeetingRepository {
  /// Schedule a new video meeting
  Future<Either<Failure, VideoMeetingEntity>> scheduleMeeting({
    required String classroomId,
    required String title,
    required String description,
    required DateTime startTime,
    required String instructorId,
  });

  /// Get meeting by ID
  Future<Either<Failure, VideoMeetingEntity>> getMeetingById(String meetingId);

  /// Get all meetings for a classroom
  Future<Either<Failure, List<VideoMeetingEntity>>> getClassroomMeetings(
    String classroomId,
  );

  /// Get active meetings
  Future<Either<Failure, List<VideoMeetingEntity>>> getActiveMeetings();

  /// Join meeting (add participant)
  Future<Either<Failure, VideoMeetingEntity>> joinMeeting({
    required String meetingId,
    required String userId,
    required String userName,
    required String userRole,
  });

  /// Leave meeting (remove participant)
  Future<Either<Failure, VideoMeetingEntity>> leaveMeeting({
    required String meetingId,
    required String userId,
  });

  /// End meeting
  Future<Either<Failure, VideoMeetingEntity>> endMeeting({
    required String meetingId,
    String? recordingUrl,
  });

  /// Update meeting recording URL
  Future<Either<Failure, void>> updateMeetingRecording({
    required String meetingId,
    required String recordingUrl,
  });

  /// Send chat message
  Future<Either<Failure, MeetingChatMessageEntity>> sendChatMessage({
    required String meetingId,
    required String userId,
    required String userName,
    required String message,
  });

  /// Get chat messages for meeting (stream)
  Stream<Either<Failure, List<MeetingChatMessageEntity>>> getChatMessagesStream(
    String meetingId,
  );

  /// Get chat messages (one-time fetch)
  Future<Either<Failure, List<MeetingChatMessageEntity>>> getChatMessages({
    required String meetingId,
    int limit = 100,
  });
}
