import 'package:bloc/bloc.dart';

import '../../domain/entities/meeting_entity.dart';
import '../../domain/repositories/meeting_repository.dart';
import 'meeting_event.dart';
import 'meeting_state.dart';

class MeetingBloc extends Bloc<MeetingEvent, MeetingState> {
  final MeetingRepository meetingRepository;

  MeetingBloc({required this.meetingRepository}) : super(const MeetingState()) {
    on<MeetingLoadUpcomingRequested>(_onLoadUpcoming);
    on<MeetingLoadPastRequested>(_onLoadPast);
    on<MeetingLoadLiveRequested>(_onLoadLive);
    on<MeetingLoadByIdRequested>(_onLoadById);
    on<MeetingCreateRequested>(_onCreate);
    on<MeetingUpdateRequested>(_onUpdate);
  }

  Future<void> _onLoadUpcoming(
    MeetingLoadUpcomingRequested event,
    Emitter<MeetingState> emit,
  ) async {
    emit(state.copyWith(isLoadingUpcoming: true));
    try {
      final meetings = await meetingRepository.getUpcomingMeetings(event.odId);
      emit(state.copyWith(
        upcomingMeetings: meetings,
        isLoadingUpcoming: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        upcomingError: e.toString(),
        isLoadingUpcoming: false,
      ));
    }
  }

  Future<void> _onLoadPast(
    MeetingLoadPastRequested event,
    Emitter<MeetingState> emit,
  ) async {
    emit(state.copyWith(isLoadingPast: true));
    try {
      final meetings = await meetingRepository.getPastMeetings(event.odId);
      emit(state.copyWith(
        pastMeetings: meetings,
        isLoadingPast: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        pastError: e.toString(),
        isLoadingPast: false,
      ));
    }
  }

  Future<void> _onLoadLive(
    MeetingLoadLiveRequested event,
    Emitter<MeetingState> emit,
  ) async {
    emit(state.copyWith(isLoadingLive: true));
    try {
      final meetings = await meetingRepository.getLiveMeetings();
      emit(state.copyWith(
        liveMeetings: meetings,
        isLoadingLive: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        liveError: e.toString(),
        isLoadingLive: false,
      ));
    }
  }

  Future<void> _onLoadById(
    MeetingLoadByIdRequested event,
    Emitter<MeetingState> emit,
  ) async {
    emit(state.copyWith(isLoadingMeeting: true));
    try {
      final meeting = await meetingRepository.getMeetingById(event.meetingId);
      emit(state.copyWith(
        currentMeeting: meeting,
        isLoadingMeeting: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        createError: e.toString(),
        isLoadingMeeting: false,
      ));
    }
  }

  Future<void> _onCreate(
    MeetingCreateRequested event,
    Emitter<MeetingState> emit,
  ) async {
    emit(state.copyWith(isCreating: true));
    try {
      final newMeeting = MeetingEntity(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: event.title,
        description: event.description,
        hostName: event.hostName,
        hostPhotoUrl: event.hostPhotoUrl,
        scheduledStartTime: event.scheduledStartTime,
        durationMinutes: event.durationMinutes,
        formattedDuration: '${event.durationMinutes}m',
        canJoin: false,
        isLive: false,
        status: MeetingStatus.scheduled,
        timeUntilStart: '',
        meetingLink: '',
        lessonId: event.lessonId,
        lessonTitle: event.lessonTitle,
        modelId: event.modelId,
        modelTitle: event.modelTitle,
        isRecordingEnabled: event.isRecordingEnabled,
        isChatEnabled: event.isChatEnabled,
        isScreenShareEnabled: event.isScreenShareEnabled,
      );
      await meetingRepository.createMeeting(newMeeting);
      emit(state.copyWith(
        isCreating: false,
        successMessage: 'Meeting created successfully!',
      ));
    } catch (e) {
      emit(state.copyWith(
        createError: e.toString(),
        isCreating: false,
      ));
    }
  }

  Future<void> _onUpdate(
    MeetingUpdateRequested event,
    Emitter<MeetingState> emit,
  ) async {
    emit(state.copyWith(isCreating: true));
    try {
      final updatedMeeting = MeetingEntity(
        id: event.id,
        title: event.title,
        description: event.description,
        hostName: '', // This should be fetched from the original meeting
        scheduledStartTime: event.scheduledStartTime,
        durationMinutes: event.durationMinutes,
        formattedDuration: '${event.durationMinutes}m',
        canJoin: false,
        isLive: false,
        status: MeetingStatus.scheduled,
        timeUntilStart: '',
        meetingLink: '',
        lessonId: event.lessonId,
        lessonTitle: event.lessonTitle,
        modelId: event.modelId,
        modelTitle: event.modelTitle,
        isRecordingEnabled: event.isRecordingEnabled,
        isChatEnabled: event.isChatEnabled,
        isScreenShareEnabled: event.isScreenShareEnabled,
      );
      await meetingRepository.updateMeeting(updatedMeeting);
      emit(state.copyWith(
        isCreating: false,
        successMessage: 'Meeting updated successfully!',
      ));
    } catch (e) {
      emit(state.copyWith(
        createError: e.toString(),
        isCreating: false,
      ));
    }
  }
}
