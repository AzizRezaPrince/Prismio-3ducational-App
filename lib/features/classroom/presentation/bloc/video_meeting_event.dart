import 'package:equatable/equatable.dart';

abstract class VideoMeetingEvent extends Equatable {
  const VideoMeetingEvent();

  @override
  List<Object> get props => [];
}

class VideoMeetingScheduleRequested extends VideoMeetingEvent {
  final String classroomId;
  final String title;
  final String description;
  final DateTime startTime;
  final String instructorId;

  const VideoMeetingScheduleRequested({
    required this.classroomId,
    required this.title,
    required this.description,
    required this.startTime,
    required this.instructorId,
  });

  @override
  List<Object> get props => [classroomId, title, description, startTime, instructorId];
}

class VideoMeetingLoadRequested extends VideoMeetingEvent {
  final String meetingId;

  const VideoMeetingLoadRequested({required this.meetingId});

  @override
  List<Object> get props => [meetingId];
}

class VideoMeetingsForClassroomLoadRequested extends VideoMeetingEvent {
  final String classroomId;

  const VideoMeetingsForClassroomLoadRequested({required this.classroomId});

  @override
  List<Object> get props => [classroomId];
}

class VideoMeetingsActiveLloadRequested extends VideoMeetingEvent {
  const VideoMeetingsActiveLloadRequested();

  @override
  List<Object> get props => [];
}

class VideoMeetingJoinRequested extends VideoMeetingEvent {
  final String meetingId;
  final String userId;
  final String userName;
  final String userRole;

  const VideoMeetingJoinRequested({
    required this.meetingId,
    required this.userId,
    required this.userName,
    required this.userRole,
  });

  @override
  List<Object> get props => [meetingId, userId, userName, userRole];
}

class VideoMeetingLeaveRequested extends VideoMeetingEvent {
  final String meetingId;
  final String userId;

  const VideoMeetingLeaveRequested({
    required this.meetingId,
    required this.userId,
  });

  @override
  List<Object> get props => [meetingId, userId];
}

class VideoMeetingChatMessagesLoadRequested extends VideoMeetingEvent {
  final String meetingId;

  const VideoMeetingChatMessagesLoadRequested({required this.meetingId});

  @override
  List<Object> get props => [meetingId];
}

class VideoMeetingChatMessageSendRequested extends VideoMeetingEvent {
  final String meetingId;
  final String userId;
  final String userName;
  final String message;

  const VideoMeetingChatMessageSendRequested({
    required this.meetingId,
    required this.userId,
    required this.userName,
    required this.message,
  });

  @override
  List<Object> get props => [meetingId, userId, userName, message];
}

class VideoMeetingEndRequested extends VideoMeetingEvent {
  final String meetingId;
  final String? recordingUrl;

  const VideoMeetingEndRequested({
    required this.meetingId,
    this.recordingUrl,
  });

  @override
  List<Object> get props => [meetingId, recordingUrl ?? ''];
}

class VideoMeetingRecordingUrlUpdated extends VideoMeetingEvent {
  final String meetingId;
  final String recordingUrl;

  const VideoMeetingRecordingUrlUpdated({
    required this.meetingId,
    required this.recordingUrl,
  });

  @override
  List<Object> get props => [meetingId, recordingUrl];
}