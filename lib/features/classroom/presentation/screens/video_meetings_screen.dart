import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/video_meeting_entity.dart';
import '../bloc/video_meeting_bloc.dart';
import '../bloc/video_meeting_event.dart';
import '../bloc/video_meeting_state.dart';
import 'video_conference_screen.dart';

/// Screen for viewing and managing video meetings
class VideoMeetingsScreen extends StatefulWidget {
  const VideoMeetingsScreen({Key? key}) : super(key: key);

  @override
  State<VideoMeetingsScreen> createState() => _VideoMeetingsScreenState();
}

class _VideoMeetingsScreenState extends State<VideoMeetingsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final String _userId = 'user123'; // TODO: Get from auth
  final String _userName = 'Student'; // TODO: Get from auth
  final String _userRole = 'student'; // TODO: Get from auth

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    // Load active meetings after frame is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<VideoMeetingBloc>().add(
        const VideoMeetingsActiveLloadRequested(),
      );
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Video Meetings'),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.videocam), text: 'Active Now'),
            Tab(icon: Icon(Icons.schedule), text: 'Scheduled'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildActiveMeetingsTab(), _buildScheduledMeetingsTab()],
      ),
    );
  }

  Widget _buildActiveMeetingsTab() {
    return BlocBuilder<VideoMeetingBloc, VideoMeetingState>(
      builder: (context, state) {
        if (state is VideoMeetingLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is VideoMeetingsListLoaded) {
          final activeMeetings = state.meetings
              .where((m) => m.status == 'active')
              .toList();

          if (activeMeetings.isEmpty) {
            return _buildEmptyState(
              icon: Icons.videocam_off_outlined,
              title: 'No Active Meetings',
              subtitle: 'Check back later for live sessions',
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: activeMeetings.length,
            itemBuilder: (context, index) {
              final meeting = activeMeetings[index];
              return _buildMeetingCard(context, meeting);
            },
          );
        }

        if (state is VideoMeetingError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                const SizedBox(height: 16),
                Text('Error: ${state.message}'),
              ],
            ),
          );
        }

        return _buildEmptyState(
          icon: Icons.videocam_off_outlined,
          title: 'No Meetings',
          subtitle: 'There are no meetings available',
        );
      },
    );
  }

  Widget _buildScheduledMeetingsTab() {
    return BlocBuilder<VideoMeetingBloc, VideoMeetingState>(
      builder: (context, state) {
        if (state is VideoMeetingLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is VideoMeetingsListLoaded) {
          final scheduledMeetings = state.meetings
              .where((m) => m.status == 'scheduled')
              .toList();

          if (scheduledMeetings.isEmpty) {
            return _buildEmptyState(
              icon: Icons.event_outlined,
              title: 'No Scheduled Meetings',
              subtitle: 'Check back later for upcoming sessions',
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: scheduledMeetings.length,
            itemBuilder: (context, index) {
              final meeting = scheduledMeetings[index];
              return _buildMeetingCard(context, meeting);
            },
          );
        }

        if (state is VideoMeetingError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                const SizedBox(height: 16),
                Text('Error: ${state.message}'),
              ],
            ),
          );
        }

        return _buildEmptyState(
          icon: Icons.event_outlined,
          title: 'No Meetings',
          subtitle: 'There are no meetings available',
        );
      },
    );
  }

  Widget _buildMeetingCard(BuildContext context, VideoMeetingEntity meeting) {
    final statusColor = meeting.status == 'active' ? Colors.green : Colors.blue;
    final instructor = meeting.getInstructor();

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status indicator
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              border: Border(bottom: BorderSide(color: statusColor)),
            ),
            child: Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: statusColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        meeting.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        meeting.status.toUpperCase(),
                        style: TextStyle(
                          fontSize: 12,
                          color: statusColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                if (meeting.status == 'active')
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.fiber_manual_record,
                          size: 8,
                          color: Colors.white,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'LIVE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          // Meeting details
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (meeting.description != null &&
                    meeting.description!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      meeting.description!,
                      style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                    ),
                  ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Participants: ${meeting.participantCount}',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        if (instructor != null)
                          Text(
                            'Instructor: ${instructor.userName}',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        Text(
                          'Start: ${meeting.startTime.hour}:${meeting.startTime.minute.toString().padLeft(2, '0')}',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                    ElevatedButton.icon(
                      onPressed: () => _joinMeeting(context, meeting),
                      icon: const Icon(Icons.videocam),
                      label: Text(
                        meeting.status == 'active' ? 'JOIN' : 'READY',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  void _joinMeeting(BuildContext context, VideoMeetingEntity meeting) {
    if (meeting.status == 'scheduled') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This meeting has not started yet'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    // Navigate to video conference screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VideoConferenceScreen(
          meetingId: meeting.id,
          userId: _userId,
          userName: _userName,
          userRole: _userRole,
        ),
      ),
    );
  }
}
