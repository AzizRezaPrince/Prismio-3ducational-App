import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../../domain/entities/meeting_entity.dart';

class MeetingInvitationSheet extends StatelessWidget {
  final MeetingEntity meeting;

  const MeetingInvitationSheet({super.key, required this.meeting});

  static Future<void> show(BuildContext context, MeetingEntity meeting) {
    return showModalBottomSheet(
      context: context,
      builder: (_) => MeetingInvitationSheet(meeting: meeting),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Invite to "${meeting.title}"',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          Text(
            'Share this link with participants:',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 8),
          SelectableText(
            meeting.meetingLink,
            style: const TextStyle(
              color: Colors.blue,
              decoration: TextDecoration.underline,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              Share.share(
                'Join my class "${meeting.title}" on Prismio: ${meeting.meetingLink}',
              );
            },
            icon: const Icon(Icons.share),
            label: const Text('Share Link'),
          ),
        ],
      ),
    );
  }
}