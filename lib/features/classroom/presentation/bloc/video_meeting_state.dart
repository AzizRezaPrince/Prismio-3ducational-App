import 'package:equatable/equatable.dart';

import '../../domain/entities/video_meeting_entity.dart';

abstract class VideoMeetingState extends Equatable {
  const VideoMeetingState();

  @override
  List<Object> get props => [];
}

class VideoMeetingInitial extends VideoMeetingState {}

class VideoMeetingLoading extends VideoMeetingState {}

class VideoMeetingScheduled extends VideoMeetingState {
  final VideoMeetingEntity meeting;

  const VideoMeetingScheduled({required this.meeting});

  @override
  List<Object> get props => [meeting];
}

class VideoMeetingLoaded extends VideoMeetingState {
  final VideoMeetingEntity meeting;

  const VideoMeetingLoaded({required this.meeting});

  @override
  List<Object> get props => [meeting];
}

class VideoMeetingJoined extends VideoMeetingState {
  final VideoMeetingEntity meeting;

  const VideoMeetingJoined({required this.meeting});

  @override
  List<Object> get props => [meeting];
}

class VideoMeetingLeft extends VideoMeetingState {
  final String meetingId;

  const VideoMeetingLeft({required this.meetingId});

  @override
  List<Object> get props => [meetingId];
}

class VideoMeetingEnded extends VideoMeetingState {
  final VideoMeetingEntity meeting;

  const VideoMeetingEnded({required this.meeting});

  @override
  List<Object> get props => [meeting];
}

class VideoMeetingsListLoaded extends VideoMeetingState {
  final List<VideoMeetingEntity> meetings;

  const VideoMeetingsListLoaded({required this.meetings});

  @override
  List<Object> get props => [meetings];
}

class VideoMeetingChatMessagesLoaded extends VideoMeetingState {
  final List<MeetingChatMessageEntity> messages;
  final String meetingId;

  const VideoMeetingChatMessagesLoaded({
    required this.messages,
    required this.meetingId,
  });

  @override
  List<Object> get props => [messages, meetingId];
}

class VideoMeetingChatMessageSent extends VideoMeetingState {
  final MeetingChatMessageEntity message;

  const VideoMeetingChatMessageSent({required this.message});

  @override
  List<Object> get props => [message];
}

class VideoMeetingError extends VideoMeetingState {
  final String message;

  const VideoMeetingError({required this.message});

  @override
  List<Object> get props => [message];
}
