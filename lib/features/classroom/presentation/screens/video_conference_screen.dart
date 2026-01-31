import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/video_meeting_entity.dart';
import '../bloc/video_meeting_bloc.dart';
import '../bloc/video_meeting_event.dart';
import '../bloc/video_meeting_state.dart';

class VideoConferenceScreen extends StatefulWidget {
  final String meetingId;
  final String userId;
  final String userName;
  final String userRole;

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
  late TextEditingController _messageController;
  bool _showChat = true;

  @override
  void initState() {
    super.initState();
    _messageController = TextEditingController();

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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VideoMeetingBloc, VideoMeetingState>(
      builder: (context, state) {
        if (state is VideoMeetingJoined) {
          return WillPopScope(
            onWillPop: () async {
              _leaveMeeting();
              return true;
            },
            child: Scaffold(
              appBar: AppBar(
                title: Text(state.meeting.title),
                elevation: 0,
                actions: [
                  IconButton(
                    icon: Icon(_showChat ? Icons.chat : Icons.chat_bubble_outline),
                    onPressed: () {
                      setState(() {
                        _showChat = !_showChat;
                      });
                    },
                    tooltip: _showChat ? 'Hide Chat' : 'Show Chat',
                  ),
                  if (widget.userRole == 'instructor')
                    IconButton(
                      icon: const Icon(Icons.call_end, color: Colors.red),
                      onPressed: () => _showEndMeetingDialog(context),
                      tooltip: 'End Meeting',
                    ),
                ],
              ),
              body: Row(
                children: [
                  // Video Meeting View (full width or 75%)
                  Expanded(
                    flex: _showChat && MediaQuery.of(context).size.width > 800 ? 3 : 4,
                    child: _buildJitsiMeetingView(state.meeting),
                  ),
                  // Chat Sidebar (25% on desktop only)
                  if (_showChat && MediaQuery.of(context).size.width > 800)
                    Expanded(flex: 1, child: _buildChatPanel(context, state)),
                ],
              ),
            ),
          );
        }

        if (state is VideoMeetingLoaded) {
          return Scaffold(
            appBar: AppBar(title: const Text('Joining Meeting...')),
            body: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Joining meeting...'),
                ],
              ),
            ),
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
                  Text(
                    'Error: ${state.message}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),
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

  Widget _buildJitsiMeetingView(VideoMeetingEntity meeting) {
    return Container(
      color: Colors.black,
      child: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.videocam, size: 64, color: Colors.white),
                const SizedBox(height: 16),
                Text(
                  meeting.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Meeting in progress...',
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _leaveMeeting() {
    context.read<VideoMeetingBloc>().add(
      VideoMeetingLeaveRequested(
        meetingId: widget.meetingId,
        userId: widget.userId,
      ),
    );
  }

  void _showEndMeetingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('End Meeting?'),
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
              Navigator.pop(context);
            },
            child: const Text('End Meeting', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Widget _buildChatPanel(BuildContext context, VideoMeetingState state) {
    List<MeetingChatMessageEntity> messages = [];

    if (state is VideoMeetingChatMessagesLoaded) {
      messages = state.messages;
    }

    return Column(
      children: [
        // Chat header
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
            ),
          ),
          child: const Row(
            children: [
              Icon(Icons.chat, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Meeting Chat',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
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
                  reverse: true,
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final message = messages[messages.length - 1 - index];
                    return _buildChatMessage(message);
                  },
                ),
        ),
        // Message input
        Container(
          padding: const EdgeInsets.all(8),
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
                      borderRadius: BorderRadius.circular(4),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                  ),
                  maxLines: 1,
                ),
              ),
              const SizedBox(width: 8),
              FloatingActionButton(
                mini: true,
                onPressed: () {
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
                },
                child: const Icon(Icons.send, size: 18),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildChatMessage(MeetingChatMessageEntity message) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message.userName,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            message.message,
            style: const TextStyle(fontSize: 13),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
