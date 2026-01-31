import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../domain/entities/announcement_entity.dart';

/// Card widget displaying a single announcement
class AnnouncementCard extends StatelessWidget {
  final AnnouncementEntity announcement;
  final bool isTeacher;
  final VoidCallback? onDelete;
  final void Function(bool)? onPin;
  final VoidCallback? onComment;

  const AnnouncementCard({
    super.key,
    required this.announcement,
    this.isTeacher = false,
    this.onDelete,
    this.onPin,
    this.onComment,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Pinned indicator
          if (announcement.isPinned)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              color: Theme.of(context).colorScheme.primaryContainer,
              child: Row(
                children: [
                  Icon(
                    Icons.push_pin,
                    size: 14,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Pinned',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with author info
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Author avatar
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: announcement.authorPhotoUrl != null
                          ? NetworkImage(announcement.authorPhotoUrl!)
                          : null,
                      child: announcement.authorPhotoUrl == null
                          ? Text(
                              announcement.authorName[0].toUpperCase(),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          : null,
                    ),
                    const SizedBox(width: 12),
                    // Author name and time
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                announcement.authorName,
                                style: Theme.of(context).textTheme.titleSmall
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              if (announcement.authorRole ==
                                  AnnouncementAuthorRole.teacher) ...[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primaryContainer,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    'Teacher',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w500,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _formatTimestamp(announcement.createdAt),
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.outline,
                                ),
                          ),
                        ],
                      ),
                    ),
                    // Options menu
                    if (onDelete != null || onPin != null)
                      PopupMenuButton<String>(
                        icon: Icon(
                          Icons.more_vert,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        onSelected: (value) {
                          switch (value) {
                            case 'delete':
                              onDelete?.call();
                              break;
                            case 'pin':
                              onPin?.call(!announcement.isPinned);
                              break;
                            case 'edit':
                              // TODO: Edit announcement
                              break;
                          }
                        },
                        itemBuilder: (context) => [
                          if (isTeacher)
                            PopupMenuItem(
                              value: 'pin',
                              child: ListTile(
                                leading: Icon(
                                  announcement.isPinned
                                      ? Icons.push_pin_outlined
                                      : Icons.push_pin,
                                ),
                                title: Text(
                                  announcement.isPinned ? 'Unpin' : 'Pin',
                                ),
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                          const PopupMenuItem(
                            value: 'edit',
                            child: ListTile(
                              leading: Icon(Icons.edit_outlined),
                              title: Text('Edit'),
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                          if (onDelete != null)
                            const PopupMenuItem(
                              value: 'delete',
                              child: ListTile(
                                leading: Icon(
                                  Icons.delete_outline,
                                  color: Colors.red,
                                ),
                                title: Text(
                                  'Delete',
                                  style: TextStyle(color: Colors.red),
                                ),
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                        ],
                      ),
                  ],
                ),

                const SizedBox(height: 12),

                // Content
                Text(
                  announcement.content,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),

                // Attachments
                if (announcement.attachments.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: announcement.attachments.map((attachment) {
                      return _buildAttachmentChip(context, attachment);
                    }).toList(),
                  ),
                ],
              ],
            ),
          ),

          // Footer with comment count
          const Divider(height: 1),
          InkWell(
            onTap: onComment,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Icon(
                    Icons.chat_bubble_outline,
                    size: 18,
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    announcement.commentCount == 0
                        ? 'Add class comment'
                        : '${announcement.commentCount} class comment${announcement.commentCount > 1 ? 's' : ''}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttachmentChip(
    BuildContext context,
    AnnouncementAttachment attachment,
  ) {
    IconData icon;
    Color color;

    switch (attachment.type) {
      case AnnouncementAttachmentType.file:
        icon = Icons.description_outlined;
        color = Colors.blue;
        break;
      case AnnouncementAttachmentType.link:
        icon = Icons.link;
        color = Colors.purple;
        break;
      case AnnouncementAttachmentType.lesson:
        icon = Icons.book_outlined;
        color = Colors.orange;
        break;
      case AnnouncementAttachmentType.model:
        icon = Icons.view_in_ar;
        color = Colors.teal;
        break;
      case AnnouncementAttachmentType.quiz:
        icon = Icons.quiz_outlined;
        color = Colors.pink;
        break;
      case AnnouncementAttachmentType.assignment:
        icon = Icons.assignment_outlined;
        color = Colors.indigo;
        break;
      case AnnouncementAttachmentType.audioTextbook:
        icon = Icons.headphones_outlined;
        color = Colors.green;
        break;
    }

    return ActionChip(
      avatar: Icon(icon, size: 18, color: color),
      label: Text(attachment.title, style: TextStyle(color: color)),
      onPressed: () {
        // Open attachment
      },
      backgroundColor: color.withValues(alpha: 0.1),
      side: BorderSide(color: color.withValues(alpha: 0.3)),
    );
  }

  String _formatTimestamp(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays == 0) {
      return timeago.format(dateTime, locale: 'en_short');
    } else if (difference.inDays < 7) {
      return timeago.format(dateTime);
    } else {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    }
  }
}
