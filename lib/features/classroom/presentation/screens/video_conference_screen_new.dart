import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jitsi_meet_flutter_sdk/jitsi_meet_flutter_sdk.dart';
import '../../../services/jitsi_meet_service.dart';
import '../../domain/entities/video_meeting_entity.dart';
import '../bloc/video_meeting_bloc.dart';
import '../bloc/video_meeting_event.dart';
import '../bloc/video_meeting_state.dart';

// Extension to extract room name from Jitsi URL
extension StringExtensions on String {
  String getRoomName() {
    // Extract room name from Jitsi URL like https://meet.jitsi.org/roomName
    final uri = Uri.parse(this);
    final pathSegments = uri.pathSegments;
    if (pathSegments.isNotEmpty) {
      return pathSegments.last;
    }
    return this; // fallback
  }
}

class VideoConferenceScreen extends StatefulWidget {
  final String meetingId;
  final String userId;
  final String userName;
  final String userRole; // 'instructor' or 'student'

  const VideoConferenceScreen({
    Key? key,
    required this.meetingId,
    required this.userId,
    required this.userName,
    required this.userRole,
  }) : super(key: key);

  @override
  State<VideoConferenceScreen> createState() => _VideoConferenceScreenState();
}

class _VideoConferenceScreenState extends State<VideoConferenceScreen> {
  final JitsiMeetService _jitsiService = JitsiMeetService();
  bool _showChat = true;
  bool _isInMeeting = false;
  late TextEditingController _messageController;

  @override
  void initState() {
    super.initState();
    _messageController = TextEditingController();

    // Set up Jitsi meeting event listener
    _setupJitsiListener();

    // Load meeting and chat after frame is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeMeeting();
    });
  }

  void _initializeMeeting() {
    // Load meeting details first
    context.read<VideoMeetingBloc>().add(
      VideoMeetingLoadRequested(meetingId: widget.meetingId),
    );

    // Join the meeting
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        context.read<VideoMeetingBloc>().add(
          VideoMeetingJoinRequested(
            meetingId: widget.meetingId,
            userId: widget.userId,
            userName: widget.userName,
            userRole: widget.userRole,
          ),
        );
      }
    });

    // Load chat messages
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) {
        context.read<VideoMeetingBloc>().add(
          VideoMeetingChatMessagesLoadRequested(meetingId: widget.meetingId),
        );
      }
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _jitsiService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VideoMeetingBloc, VideoMeetingState>(
      builder: (context, state) {
        if (state is VideoMeetingJoined) {
          // Start Jitsi meeting when BLoC state is joined
          if (!_isInMeeting) {
            _startJitsiMeeting(state.meeting);
          }

          return Scaffold(
            appBar: AppBar(
              title: Text(state.meeting.title),
              elevation: 0,
              actions: [
                if (widget.userRole == 'instructor')
                  IconButton(
                    icon: const Icon(Icons.call_end, color: Colors.red),
                    onPressed: () => _showEndMeetingDialog(context),
                    tooltip: 'End Meeting',
                  ),
              ],
            ),
            body: _buildMeetingUI(state),
            floatingActionButton: _buildFAB(context),
          );
        }

        if (state is VideoMeetingLoaded) {
          return Scaffold(
            appBar: AppBar(title: const Text('Joining Meeting...')),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        if (state is VideoMeetingError) {
          return Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text('Error: ${state.message}'),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Go Back'),
                  ),
                ],
              ),
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(title: const Text('Loading...')),
          body: const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }

  /// Start the Jitsi meeting
  Future<void> _startJitsiMeeting(VideoMeetingEntity meeting) async {
    try {
      final roomName = meeting.meetingLink.getRoomName();

      await _jitsiService.joinMeeting(
        roomName: roomName,
        userDisplayName: widget.userName,
        audioMuted: false,
        videoMuted: false,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to join meeting: $e')),
        );
      }
    }
  }

  /// Build the meeting UI with chat sidebar
  Widget _buildMeetingUI(VideoMeetingJoined state) {
    return Row(
      children: [
        // Jitsi meeting takes most of the space
        Expanded(
          flex: _showChat ? 3 : 4,
          child: Container(
            color: Colors.black,
            child: const Center(
              child: Text(
                'Jitsi Meeting Active\n\nUse the Jitsi interface for video/audio controls',
                style: TextStyle(color: Colors.white, fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
        // Chat sidebar
        if (_showChat && MediaQuery.of(context).size.width > 800)
          Expanded(flex: 1, child: _buildChatPanel()),
      ],
    );
  }

  Widget _buildChatPanel() {
    return BlocBuilder<VideoMeetingBloc, VideoMeetingState>(
      builder: (context, state) {
        List<MeetingChatMessageEntity> messages = [];

        if (state is VideoMeetingChatMessagesLoaded) {
          messages = state.messages;
        }

        return Column(
          children: [
            // Chat header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Meeting Chat',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (MediaQuery.of(context).size.width <= 800)
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => setState(() => _showChat = false),
                    ),
                ],
              ),
            ),
            // Messages list
            Expanded(
              child: messages.isEmpty
                  ? Center(
                      child: Text(
                        'No messages yet',
                        style: TextStyle(color: Colors.grey[400]),
                      ),
                    )
                  : ListView.builder(
                      itemCount: messages.length,
                      reverse: true,
                      itemBuilder: (context, index) {
                        final msg = messages[messages.length - 1 - index];
                        return _buildChatMessage(msg);
                      },
                    ),
            ),
            // Message input
            _buildMessageInput(),
          ],
        );
      },
    );
  }

  Widget _buildChatMessage(MeetingChatMessageEntity msg) {
    final isSystemMessage = msg.isSystemMessage;
    final timeStr =
        '${msg.timestamp.hour}:${msg.timestamp.minute.toString().padLeft(2, '0')}';

    if (isSystemMessage) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        child: Center(
          child: Text(
            msg.message,
            style: TextStyle(
              fontSize: 12,
              fontStyle: FontStyle.italic,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  msg.userName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                timeStr,
                style: const TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(msg.message, style: const TextStyle(fontSize: 13)),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey[300]!)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _messageController,
              decoration: InputDecoration(
                hintText: 'Type message...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
              maxLines: 1,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _sendMessage(),
            ),
          ),
          const SizedBox(width: 8),
          FloatingActionButton(
            mini: true,
            onPressed: _sendMessage,
            child: const Icon(Icons.send),
          ),
        ],
      ),
    );
  }

  void _sendMessage() {
    if (_messageController.text.isNotEmpty) {
      context.read<VideoMeetingBloc>().add(
        VideoMeetingChatMessageSendRequested(
          meetingId: widget.meetingId,
          userId: widget.userId,
          userName: widget.userName,
          message: _messageController.text,
        ),
      );
      _messageController.clear();
    }
  }

  Widget? _buildFAB(BuildContext context) {
    if (MediaQuery.of(context).size.width <= 800) {
      return FloatingActionButton(
        onPressed: () => setState(() => _showChat = !_showChat),
        tooltip: _showChat ? 'Hide Chat' : 'Show Chat',
        child: Icon(_showChat ? Icons.chat : Icons.chat_bubble_outline),
      );
    }
    return null;
  }

  void _showEndMeetingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('End Meeting'),
        content: const Text(
          'Are you sure you want to end this meeting for all participants?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<VideoMeetingBloc>().add(
                VideoMeetingEndRequested(meetingId: widget.meetingId),
              );
              Navigator.pop(context);
              Navigator.pop(context); // Return to previous screen
            },
            child: const Text(
              'End Meeting',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
