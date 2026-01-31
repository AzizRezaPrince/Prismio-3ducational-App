import '../entities/meeting_entity.dart';

abstract class MeetingRepository {
  Future<List<MeetingEntity>> getUpcomingMeetings(String userId);
  Future<List<MeetingEntity>> getPastMeetings(String userId);
  Future<List<MeetingEntity>> getLiveMeetings();
  Future<MeetingEntity> getMeetingById(String meetingId);
  Future<void> createMeeting(MeetingEntity meeting);
  Future<void> updateMeeting(MeetingEntity meeting);
}
