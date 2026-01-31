import 'package:equatable/equatable.dart';

import '../../domain/entities/meeting_entity.dart';

class MeetingState extends Equatable {
  final List<MeetingEntity> upcomingMeetings;
  final bool isLoadingUpcoming;
  final String? upcomingError;

  final List<MeetingEntity> liveMeetings;
  final bool isLoadingLive;
  final String? liveError;

  final List<MeetingEntity> pastMeetings;
  final bool isLoadingPast;
  final String? pastError;

  final bool isCreating;
  final bool isLoadingMeeting;
  final String? successMessage;
  final String? createError;
  final MeetingEntity? currentMeeting;

  const MeetingState({
    this.upcomingMeetings = const [],
    this.isLoadingUpcoming = false,
    this.upcomingError,
    this.liveMeetings = const [],
    this.isLoadingLive = false,
    this.liveError,
    this.pastMeetings = const [],
    this.isLoadingPast = false,
    this.pastError,
    this.isCreating = false,
    this.isLoadingMeeting = false,
    this.successMessage,
    this.createError,
    this.currentMeeting,
  });

  MeetingState copyWith({
    List<MeetingEntity>? upcomingMeetings,
    bool? isLoadingUpcoming,
    String? upcomingError,
    List<MeetingEntity>? liveMeetings,
    bool? isLoadingLive,
    String? liveError,
    List<MeetingEntity>? pastMeetings,
    bool? isLoadingPast,
    String? pastError,
    bool? isCreating,
    bool? isLoadingMeeting,
    String? successMessage,
    String? createError,
    MeetingEntity? currentMeeting,
  }) {
    return MeetingState(
      upcomingMeetings: upcomingMeetings ?? this.upcomingMeetings,
      isLoadingUpcoming: isLoadingUpcoming ?? this.isLoadingUpcoming,
      upcomingError: upcomingError,
      liveMeetings: liveMeetings ?? this.liveMeetings,
      isLoadingLive: isLoadingLive ?? this.isLoadingLive,
      liveError: liveError,
      pastMeetings: pastMeetings ?? this.pastMeetings,
      isLoadingPast: isLoadingPast ?? this.isLoadingPast,
      pastError: pastError,
      isCreating: isCreating ?? this.isCreating,
      isLoadingMeeting: isLoadingMeeting ?? this.isLoadingMeeting,
      successMessage: successMessage,
      createError: createError,
      currentMeeting: currentMeeting ?? this.currentMeeting,
    );
  }

  @override
  List<Object?> get props => [
        upcomingMeetings,
        isLoadingUpcoming,
        upcomingError,
        liveMeetings,
        isLoadingLive,
        liveError,
        pastMeetings,
        isLoadingPast,
        pastError,
        isCreating,
        isLoadingMeeting,
        successMessage,
        createError,
        currentMeeting,
      ];
}
