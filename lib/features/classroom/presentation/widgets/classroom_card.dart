import 'package:flutter/material.dart';
import '../../domain/entities/classroom_entity.dart';

/// Card widget displaying a classroom summary
/// Similar to Google Classroom class card design
class ClassroomCard extends StatelessWidget {
  final ClassroomEntity classroom;
  final VoidCallback? onTap;
  final VoidCallback? onMorePressed;

  const ClassroomCard({
    super.key,
    required this.classroom,
    this.onTap,
    this.onMorePressed,
  });

  @override
  Widget build(BuildContext context) {
    // Parse theme color or use default
    final themeColor = classroom.themeColor != null
        ? Color(int.parse(classroom.themeColor!.replaceFirst('#', '0xFF')))
        : Theme.of(context).colorScheme.primary;

    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with cover image/color
            Container(
              height: 100,
              decoration: BoxDecoration(
                color: themeColor,
                image: classroom.coverImageUrl != null
                    ? DecorationImage(
                        image: NetworkImage(classroom.coverImageUrl!),
                        fit: BoxFit.cover,
                        colorFilter: ColorFilter.mode(
                          Colors.black.withValues(alpha: 0.3),
                          BlendMode.darken,
                        ),
                      )
                    : null,
              ),
              child: Stack(
                children: [
                  // Class info overlay
                  Positioned(
                    left: 16,
                    bottom: 12,
                    right: 48,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          classroom.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (classroom.section != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            classroom.section!,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.9),
                              fontSize: 14,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                  // More button
                  Positioned(
                    top: 8,
                    right: 8,
                    child: IconButton(
                      icon: const Icon(Icons.more_vert, color: Colors.white),
                      onPressed:
                          onMorePressed ?? () => _showOptionsMenu(context),
                    ),
                  ),
                  // Teacher avatar
                  Positioned(
                    right: 16,
                    bottom: -28,
                    child: CircleAvatar(
                      radius: 32,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 30,
                        backgroundColor: themeColor.withValues(alpha: 0.2),
                        backgroundImage: classroom.teacherPhotoUrl != null
                            ? NetworkImage(classroom.teacherPhotoUrl!)
                            : null,
                        child: classroom.teacherPhotoUrl == null
                            ? Text(
                                classroom.teacherName[0].toUpperCase(),
                                style: TextStyle(
                                  color: themeColor,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Content area
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Teacher name
                  Text(
                    classroom.teacherName,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            // Footer with stats
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                children: [
                  // Assignment icon (placeholder)
                  IconButton(
                    icon: Icon(
                      Icons.assignment_outlined,
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    tooltip: 'Classwork',
                    onPressed: () {
                      // TODO: Navigate to classwork tab
                    },
                  ),
                  // Folder icon (placeholder)
                  IconButton(
                    icon: Icon(
                      Icons.folder_outlined,
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    tooltip: 'Class Drive folder',
                    onPressed: () {
                      // TODO: Open class folder
                    },
                  ),
                  const Spacer(),
                  // Live indicator if meeting is active
                  if (classroom.isLive) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Text(
                            'LIVE',
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showOptionsMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: const Text('Edit'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Navigate to edit
              },
            ),
            ListTile(
              leading: const Icon(Icons.content_copy_outlined),
              title: const Text('Copy class code'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Copy code to clipboard
              },
            ),
            ListTile(
              leading: const Icon(Icons.archive_outlined),
              title: const Text('Archive'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Archive class
              },
            ),
            if (classroom.isArchived)
              ListTile(
                leading: const Icon(Icons.unarchive_outlined),
                title: const Text('Restore'),
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Restore class
                },
              ),
          ],
        ),
      ),
    );
  }
}

/// Compact version of ClassroomCard for horizontal lists
class ClassroomCardCompact extends StatelessWidget {
  final ClassroomEntity classroom;
  final VoidCallback? onTap;

  const ClassroomCardCompact({super.key, required this.classroom, this.onTap});

  @override
  Widget build(BuildContext context) {
    final themeColor = classroom.themeColor != null
        ? Color(int.parse(classroom.themeColor!.replaceFirst('#', '0xFF')))
        : Theme.of(context).colorScheme.primary;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: 200,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                height: 60,
                color: themeColor,
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        classroom.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              // Content
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      classroom.subject,
                      style: Theme.of(context).textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      classroom.teacherName,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.outline,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
