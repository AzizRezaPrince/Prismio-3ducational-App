import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/video_meeting_repository.dart';
import 'video_meeting_event.dart';
import 'video_meeting_state.dart';

/// BLoC for managing video meeting state
class VideoMeetingBloc extends Bloc<VideoMeetingEvent, VideoMeetingState> {
  final VideoMeetingRepository _repository;
  StreamSubscription? _chatMessagesSubscription;

  VideoMeetingBloc({required VideoMeetingRepository repository})
    : _repository = repository,
      super(VideoMeetingInitial()) {
    on<VideoMeetingScheduleRequested>(_onScheduleRequested);
    on<VideoMeetingLoadRequested>(_onLoadRequested);
    on<VideoMeetingsForClassroomLoadRequested>(_onForClassroomLoadRequested);
    on<VideoMeetingsActiveLloadRequested>(_onActiveLoadRequested);
    on<VideoMeetingJoinRequested>(_onJoinRequested);
    on<VideoMeetingLeaveRequested>(_onLeaveRequested);
    on<VideoMeetingEndRequested>(_onEndRequested);
    on<VideoMeetingChatMessageSendRequested>(_onChatMessageSendRequested);
    on<VideoMeetingChatMessagesLoadRequested>(_onChatMessagesLoadRequested);
    on<VideoMeetingRecordingUrlUpdated>(_onRecordingUrlUpdated);
  }

  /// Schedule new meeting
  Future<void> _onScheduleRequested(
    VideoMeetingScheduleRequested event,
    Emitter<VideoMeetingState> emit,
  ) async {
    emit(VideoMeetingLoading());

    final result = await _repository.scheduleMeeting(
      classroomId: event.classroomId,
      title: event.title,
      description: event.description,
      startTime: event.startTime,
      instructorId: event.instructorId,
    );

    result.fold(
      (failure) => emit(VideoMeetingError(message: failure.message)),
      (meeting) => emit(VideoMeetingScheduled(meeting: meeting)),
    );
  }

  /// Load meeting by ID
  Future<void> _onLoadRequested(
    VideoMeetingLoadRequested event,
    Emitter<VideoMeetingState> emit,
  ) async {
    emit(VideoMeetingLoading());

    final result = await _repository.getMeetingById(event.meetingId);

    result.fold(
      (failure) => emit(VideoMeetingError(message: failure.message)),
      (meeting) => emit(VideoMeetingLoaded(meeting: meeting)),
    );
  }

  /// Load all meetings for a classroom
  Future<void> _onForClassroomLoadRequested(
    VideoMeetingsForClassroomLoadRequested event,
    Emitter<VideoMeetingState> emit,
  ) async {
    emit(VideoMeetingLoading());

    final result = await _repository.getClassroomMeetings(event.classroomId);

    result.fold(
      (failure) => emit(VideoMeetingError(message: failure.message)),
      (meetings) => emit(VideoMeetingsListLoaded(meetings: meetings)),
    );
  }

  /// Load active meetings
  Future<void> _onActiveLoadRequested(
    VideoMeetingsActiveLloadRequested event,
    Emitter<VideoMeetingState> emit,
  ) async {
    emit(VideoMeetingLoading());

    final result = await _repository.getActiveMeetings();

    result.fold(
      (failure) => emit(VideoMeetingError(message: failure.message)),
      (meetings) => emit(VideoMeetingsListLoaded(meetings: meetings)),
    );
  }

  /// Join meeting
  Future<void> _onJoinRequested(
    VideoMeetingJoinRequested event,
    Emitter<VideoMeetingState> emit,
  ) async {
    emit(VideoMeetingLoading());

    final result = await _repository.joinMeeting(
      meetingId: event.meetingId,
      userId: event.userId,
      userName: event.userName,
      userRole: event.userRole,
    );

    result.fold(
      (failure) => emit(VideoMeetingError(message: failure.message)),
      (meeting) => emit(VideoMeetingJoined(meeting: meeting)),
    );
  }

  /// Leave meeting
  Future<void> _onLeaveRequested(
    VideoMeetingLeaveRequested event,
    Emitter<VideoMeetingState> emit,
  ) async {
    final result = await _repository.leaveMeeting(
      meetingId: event.meetingId,
      userId: event.userId,
    );

    result.fold(
      (failure) => emit(VideoMeetingError(message: failure.message)),
      (meeting) => emit(VideoMeetingLeft(meetingId: event.meetingId)),
    );
  }

  /// End meeting
  Future<void> _onEndRequested(
    VideoMeetingEndRequested event,
    Emitter<VideoMeetingState> emit,
  ) async {
    final result = await _repository.endMeeting(
      meetingId: event.meetingId,
      recordingUrl: event.recordingUrl,
    );

    result.fold(
      (failure) => emit(VideoMeetingError(message: failure.message)),
      (meeting) => emit(VideoMeetingEnded(meeting: meeting)),
    );
  }

  /// Send chat message
  Future<void> _onChatMessageSendRequested(
    VideoMeetingChatMessageSendRequested event,
    Emitter<VideoMeetingState> emit,
  ) async {
    final result = await _repository.sendChatMessage(
      meetingId: event.meetingId,
      userId: event.userId,
      userName: event.userName,
      message: event.message,
    );

    result.fold(
      (failure) => emit(VideoMeetingError(message: failure.message)),
      (message) => emit(VideoMeetingChatMessageSent(message: message)),
    );
  }

  /// Load and listen to chat messages
  Future<void> _onChatMessagesLoadRequested(
    VideoMeetingChatMessagesLoadRequested event,
    Emitter<VideoMeetingState> emit,
  ) async {
    // Cancel previous subscription if exists
    await _chatMessagesSubscription?.cancel();

    // Listen to chat messages stream
    _chatMessagesSubscription = _repository
        .getChatMessagesStream(event.meetingId)
        .listen((result) {
          result.fold(
            (failure) => emit(VideoMeetingError(message: failure.message)),
            (messages) => emit(
              VideoMeetingChatMessagesLoaded(
                messages: messages,
                meetingId: event.meetingId,
              ),
            ),
          );
        });
  }

  /// Update recording URL
  Future<void> _onRecordingUrlUpdated(
    VideoMeetingRecordingUrlUpdated event,
    Emitter<VideoMeetingState> emit,
  ) async {
    final result = await _repository.updateMeetingRecording(
      meetingId: event.meetingId,
      recordingUrl: event.recordingUrl,
    );

    result.fold(
      (failure) => emit(VideoMeetingError(message: failure.message)),
      (_) {
        // Optionally reload the meeting to get updated state
      },
    );
  }

  @override
  Future<void> close() {
    _chatMessagesSubscription?.cancel();
    return super.close();
  }
}