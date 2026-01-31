import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/meeting_entity.dart';
import 'meeting_invitation_sheet.dart';

/// Card widget to display a meeting/class
class MeetingCard extends StatelessWidget {
  final MeetingEntity meeting;
  final VoidCallback? onTap;
  final VoidCallback? onJoin;
  final bool showJoinButton;
  final bool isCompact;
  final bool showShareButton;

  const MeetingCard({
    super.key,
    required this.meeting,
    this.onTap,
    this.onJoin,
    this.showJoinButton = true,
    this.isCompact = false,
    this.showShareButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: isCompact ? 0 : 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 12),
              _buildTimeInfo(context),
              if (!isCompact) ...[
                const SizedBox(height: 12),
                _buildDescription(context),
              ],
              if (meeting.lessonTitle != null ||
                  meeting.modelTitle != null) ...[
                const SizedBox(height: 12),
                _buildLinkedContent(context),
              ],
              if (showJoinButton && meeting.canJoin) ...[
                const SizedBox(height: 16),
                _buildJoinButton(context),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        // Status indicator
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _getStatusColor(),
          ),
        ),
        const SizedBox(width: 8),
        // Status text
        Text(
          _getStatusText(),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: _getStatusColor(),
            fontWeight: FontWeight.bold,
          ),
        ),
        const Spacer(),
        // Host avatar
        CircleAvatar(
          radius: 16,
          backgroundImage: meeting.hostPhotoUrl != null
              ? NetworkImage(meeting.hostPhotoUrl!)
              : null,
          child: meeting.hostPhotoUrl == null
              ? Text(meeting.hostName[0].toUpperCase())
              : null,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            meeting.hostName,
            style: Theme.of(context).textTheme.bodySmall,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildTimeInfo(BuildContext context) {
    final dateFormat = DateFormat('EEE, MMM d');
    final timeFormat = DateFormat('h:mm a');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          meeting.title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(
              Icons.calendar_today,
              size: 16,
              color: AppColors.textSecondary,
            ),
            const SizedBox(width: 4),
            Text(
              dateFormat.format(meeting.scheduledStartTime),
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(width: 16),
            Icon(Icons.access_time, size: 16, color: AppColors.textSecondary),
            const SizedBox(width: 4),
            Text(
              timeFormat.format(meeting.scheduledStartTime),
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(width: 16),
            Icon(Icons.timelapse, size: 16, color: AppColors.textSecondary),
            const SizedBox(width: 4),
            Text(
              meeting.formattedDuration,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDescription(BuildContext context) {
    return Text(
      meeting.description,
      style: Theme.of(
        context,
      ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildLinkedContent(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: [
        if (meeting.lessonTitle != null)
          Chip(
            avatar: const Icon(Icons.menu_book, size: 16),
            label: Text(meeting.lessonTitle!),
            visualDensity: VisualDensity.compact,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        if (meeting.modelTitle != null)
          Chip(
            avatar: const Icon(Icons.view_in_ar, size: 16),
            label: Text(meeting.modelTitle!),
            visualDensity: VisualDensity.compact,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
      ],
    );
  }

  Widget _buildJoinButton(BuildContext context) {
    return Row(
      children: [
        if (showShareButton)
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => MeetingInvitationSheet.show(context, meeting),
              icon: const Icon(Icons.share),
              label: const Text('Invite'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        if (showShareButton) const SizedBox(width: 12),
        Expanded(
          flex: showShareButton ? 2 : 1,
          child: ElevatedButton.icon(
            onPressed: onJoin,
            icon: Icon(meeting.isLive ? Icons.videocam : Icons.login),
            label: Text(meeting.isLive ? 'Join Now' : 'Join When Live'),
            style: ElevatedButton.styleFrom(
              backgroundColor: meeting.isLive
                  ? AppColors.success
                  : AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ],
    );
  }

  Color _getStatusColor() {
    switch (meeting.status) {
      case MeetingStatus.live:
        return AppColors.success;
      case MeetingStatus.scheduled:
        return AppColors.primary;
      case MeetingStatus.ended:
        return AppColors.textSecondary;
      case MeetingStatus.cancelled:
        return AppColors.error;
    }
  }

  String _getStatusText() {
    switch (meeting.status) {
      case MeetingStatus.live:
        return 'LIVE NOW';
      case MeetingStatus.scheduled:
        return meeting.timeUntilStart.toUpperCase();
      case MeetingStatus.ended:
        return 'ENDED';
      case MeetingStatus.cancelled:
        return 'CANCELLED';
    }
  }
}

/// Compact live meeting badge
class LiveMeetingBadge extends StatelessWidget {
  final MeetingEntity meeting;
  final VoidCallback? onTap;

  const LiveMeetingBadge({super.key, required this.meeting, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.error.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.error,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'LIVE',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.error,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                meeting.title,
                style: Theme.of(context).textTheme.bodySmall,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_ios, size: 12),
          ],
        ),
      ),
    );
  }
}
