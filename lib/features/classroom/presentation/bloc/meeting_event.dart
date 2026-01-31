import 'package:equatable/equatable.dart';

abstract class MeetingEvent extends Equatable {
  const MeetingEvent();

  @override
  List<Object?> get props => [];
}

class MeetingLoadUpcomingRequested extends MeetingEvent {
  final String odId;

  const MeetingLoadUpcomingRequested({required this.odId});

  @override
  List<Object> get props => [odId];
}

class MeetingLoadPastRequested extends MeetingEvent {
  final String odId;

  const MeetingLoadPastRequested({required this.odId});

  @override
  List<Object> get props => [odId];
}

class MeetingLoadLiveRequested extends MeetingEvent {
  const MeetingLoadLiveRequested();
}

class MeetingLoadByIdRequested extends MeetingEvent {
  final String meetingId;

  const MeetingLoadByIdRequested({required this.meetingId});

  @override
  List<Object> get props => [meetingId];
}

class MeetingCreateRequested extends MeetingEvent {
  final String title;
  final String description;
  final String hostId;
  final String hostName;
  final String? hostPhotoUrl;
  final DateTime scheduledStartTime;
  final int durationMinutes;
  final String? lessonId;
  final String? lessonTitle;
  final String? modelId;
  final String? modelTitle;
  final bool isRecordingEnabled;
  final bool isChatEnabled;
  final bool isScreenShareEnabled;

  const MeetingCreateRequested({
    required this.title,
    required this.description,
    required this.hostId,
    required this.hostName,
    this.hostPhotoUrl,
    required this.scheduledStartTime,
    required this.durationMinutes,
    this.lessonId,
    this.lessonTitle,
    this.modelId,
    this.modelTitle,
    required this.isRecordingEnabled,
    required this.isChatEnabled,
    required this.isScreenShareEnabled,
  });

  @override
  List<Object?> get props => [
        title,
        description,
        hostId,
        hostName,
        hostPhotoUrl,
        scheduledStartTime,
        durationMinutes,
        lessonId,
        lessonTitle,
        modelId,
        modelTitle,
        isRecordingEnabled,
        isChatEnabled,
        isScreenShareEnabled,
      ];
}

class MeetingUpdateRequested extends MeetingEvent {
  final String id;
  final String title;
  final String description;
  final DateTime scheduledStartTime;
  final int durationMinutes;
  final String? lessonId;
  final String? lessonTitle;
  final String? modelId;
  final String? modelTitle;
  final bool isRecordingEnabled;
  final bool isChatEnabled;
  final bool isScreenShareEnabled;

  const MeetingUpdateRequested({
    required this.id,
    required this.title,
    required this.description,
    required this.scheduledStartTime,
    required this.durationMinutes,
    this.lessonId,
    this.lessonTitle,
    this.modelId,
    this.modelTitle,
    required this.isRecordingEnabled,
    required this.isChatEnabled,
    required this.isScreenShareEnabled,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        scheduledStartTime,
        durationMinutes,
        lessonId,
        lessonTitle,
        modelId,
        modelTitle,
        isRecordingEnabled,
        isChatEnabled,
        isScreenShareEnabled,
      ];
}
