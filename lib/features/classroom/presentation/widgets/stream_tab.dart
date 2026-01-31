import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/announcement_entity.dart';
import '../bloc/classroom_bloc.dart';
import '../bloc/classroom_event.dart';
import '../bloc/classroom_state.dart';
import 'announcement_card.dart';

/// Stream tab showing announcements and class updates
/// Similar to Google Classroom's Stream view
class StreamTab extends StatefulWidget {
  final String classroomId;
  final bool isTeacher;
  final String userId;

  const StreamTab({
    super.key,
    required this.classroomId,
    required this.isTeacher,
    required this.userId,
  });

  @override
  State<StreamTab> createState() => _StreamTabState();
}

class _StreamTabState extends State<StreamTab> {
  final _announceController = TextEditingController();
  final _focusNode = FocusNode();
  bool _isComposing = false;

  @override
  void dispose() {
    _announceController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _postAnnouncement(BuildContext context) {
    if (_announceController.text.trim().isEmpty) return;

    final userName = 'Current User'; // TODO: Get from auth

    context.read<ClassroomBloc>().add(
      ClassroomAnnouncementCreateRequested(
        classroomId: widget.classroomId,
        authorId: widget.userId,
        authorName: userName,
        authorRole: widget.isTeacher
            ? AnnouncementAuthorRole.teacher
            : AnnouncementAuthorRole.student,
        content: _announceController.text.trim(),
      ),
    );

    _announceController.clear();
    setState(() => _isComposing = false);
    _focusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ClassroomBloc, ClassroomState>(
      builder: (context, state) {
        final announcements = state.sortedAnnouncements;
        final classroom = state.currentClassroom;
        final canPost =
            widget.isTeacher ||
            (classroom?.settings.allowStudentPosts ?? false);

        return RefreshIndicator(
          onRefresh: () async {
            context.read<ClassroomBloc>().add(
              ClassroomAnnouncementsLoadRequested(
                classroomId: widget.classroomId,
                refresh: true,
              ),
            );
            await Future.delayed(const Duration(milliseconds: 500));
          },
          child: CustomScrollView(
            slivers: [
              // Class info banner
              if (classroom != null)
                SliverToBoxAdapter(
                  child: _buildClassInfoBanner(context, classroom.code),
                ),

              // Compose announcement box
              if (canPost) SliverToBoxAdapter(child: _buildComposeBox(context)),

              // Active meeting banner
              if (state.hasActiveMeeting)
                SliverToBoxAdapter(child: _buildLiveBanner(context)),

              // Announcements list
              if (announcements.isEmpty)
                SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.chat_bubble_outline,
                          size: 64,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No announcements yet',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        if (widget.isTeacher) ...[
                          const SizedBox(height: 8),
                          Text(
                            'Post something to get started',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.outline,
                                ),
                          ),
                        ],
                      ],
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final announcement = announcements[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: AnnouncementCard(
                          announcement: announcement,
                          isTeacher: widget.isTeacher,
                          onDelete:
                              widget.isTeacher ||
                                  announcement.authorId == widget.userId
                              ? () => _deleteAnnouncement(
                                  context,
                                  announcement.id,
                                )
                              : null,
                          onPin: widget.isTeacher
                              ? (pinned) =>
                                    _togglePin(context, announcement.id, pinned)
                              : null,
                        ),
                      );
                    }, childCount: announcements.length),
                  ),
                ),

              // Bottom padding
              const SliverToBoxAdapter(child: SizedBox(height: 80)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildClassInfoBanner(BuildContext context, String code) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Class Code',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  code,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.copy),
            tooltip: 'Copy code',
            onPressed: () {
              // Copy to clipboard
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Code copied to clipboard')),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildComposeBox(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _announceController,
              focusNode: _focusNode,
              decoration: InputDecoration(
                hintText: 'Announce something to your class...',
                border: _isComposing
                    ? const OutlineInputBorder()
                    : InputBorder.none,
                prefixIcon: _isComposing
                    ? null
                    : const Icon(Icons.announcement_outlined),
              ),
              maxLines: _isComposing ? 4 : 1,
              onTap: () => setState(() => _isComposing = true),
              onChanged: (value) {
                if (value.isEmpty && !_focusNode.hasFocus) {
                  setState(() => _isComposing = false);
                }
              },
            ),
            if (_isComposing) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.attach_file),
                    tooltip: 'Add attachment',
                    onPressed: () {
                      // TODO: Add attachment picker
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.link),
                    tooltip: 'Add link',
                    onPressed: () {
                      // TODO: Add link dialog
                    },
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {
                      _announceController.clear();
                      setState(() => _isComposing = false);
                      _focusNode.unfocus();
                    },
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: () => _postAnnouncement(context),
                    child: const Text('Post'),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLiveBanner(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.red.withValues(alpha: 0.5),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Live Class in Progress',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                Text(
                  'Join now to participate',
                  style: TextStyle(
                    color: Colors.red.withValues(alpha: 0.8),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              // Join live class
            },
            child: const Text('Join'),
          ),
        ],
      ),
    );
  }

  void _deleteAnnouncement(BuildContext context, String announcementId) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Announcement?'),
        content: const Text('This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<ClassroomBloc>().add(
                ClassroomAnnouncementDeleteRequested(
                  classroomId: widget.classroomId,
                  announcementId: announcementId,
                ),
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _togglePin(BuildContext context, String announcementId, bool pinned) {
    context.read<ClassroomBloc>().add(
      ClassroomAnnouncementPinToggled(
        classroomId: widget.classroomId,
        announcementId: announcementId,
        isPinned: pinned,
      ),
    );
  }
}
