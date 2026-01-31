import '../../domain/entities/meeting_entity.dart';
import '../../domain/repositories/meeting_repository.dart';

class MockMeetingRepository implements MeetingRepository {
  final List<MeetingEntity> _meetings = [
    MeetingEntity(
      id: '1',
      title: 'Introduction to Flutter',
      description: 'A beginner-friendly introduction to Flutter development.',
      hostName: 'John Doe',
      scheduledStartTime: DateTime.now().add(const Duration(days: 1)),
      durationMinutes: 60,
      formattedDuration: '1h',
      canJoin: false,
      isLive: false,
      status: MeetingStatus.scheduled,
      timeUntilStart: '1d',
      meetingLink: 'https://meet.jit.si/intro-to-flutter',
      isRecordingEnabled: false,
      isChatEnabled: true,
      isScreenShareEnabled: true,
    ),
    MeetingEntity(
      id: '2',
      title: 'State Management in Flutter',
      description: 'An overview of different state management solutions.',
      hostName: 'Jane Smith',
      scheduledStartTime: DateTime.now().add(const Duration(hours: 2)),
      durationMinutes: 90,
      formattedDuration: '1h 30m',
      canJoin: true,
      isLive: false,
      status: MeetingStatus.scheduled,
      timeUntilStart: '2h',
      meetingLink: 'https://meet.jit.si/flutter-state-management',
      isRecordingEnabled: true,
      isChatEnabled: true,
      isScreenShareEnabled: true,
    ),
    MeetingEntity(
      id: '3',
      title: 'Live Coding Session',
      description: 'Building a simple app from scratch.',
      hostName: 'John Doe',
      scheduledStartTime: DateTime.now(),
      durationMinutes: 45,
      formattedDuration: '45m',
      canJoin: true,
      isLive: true,
      status: MeetingStatus.live,
      timeUntilStart: 'Live',
      meetingLink: 'https://meet.jit.si/live-coding',
      isRecordingEnabled: true,
      isChatEnabled: true,
      isScreenShareEnabled: true,
    ),
    MeetingEntity(
      id: '4',
      title: 'Past Meeting: UI/UX Design Principles',
      description: 'Principles of good UI/UX design.',
      hostName: 'Emily White',
      scheduledStartTime: DateTime.now().subtract(const Duration(days: 2)),
      durationMinutes: 60,
      formattedDuration: '1h',
      canJoin: false,
      isLive: false,
      status: MeetingStatus.ended,
      timeUntilStart: 'Ended',
      meetingLink: 'https://meet.jit.si/ui-ux-design',
      isRecordingEnabled: false,
      isChatEnabled: false,
      isScreenShareEnabled: false,
    ),
  ];

  @override
  Future<void> createMeeting(MeetingEntity meeting) async {
    await Future.delayed(const Duration(seconds: 1));
    _meetings.add(meeting);
  }

  @override
  Future<MeetingEntity> getMeetingById(String meetingId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _meetings.firstWhere((meeting) => meeting.id == meetingId);
  }

  @override
  Future<List<MeetingEntity>> getLiveMeetings() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _meetings.where((meeting) => meeting.isLive).toList();
  }

  @override
  Future<List<MeetingEntity>> getPastMeetings(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _meetings.where((meeting) => meeting.status == MeetingStatus.ended).toList();
  }

  @override
  Future<List<MeetingEntity>> getUpcomingMeetings(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _meetings.where((meeting) => meeting.status == MeetingStatus.scheduled).toList();
  }

  @override
  Future<void> updateMeeting(MeetingEntity meeting) async {
    await Future.delayed(const Duration(seconds: 1));
    final index = _meetings.indexWhere((m) => m.id == meeting.id);
    if (index != -1) {
      _meetings[index] = meeting;
    }
  }
}
