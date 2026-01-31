import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../di/injection_container.dart' as di;
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../bloc/classroom_bloc.dart';
import '../bloc/classroom_event.dart';
import '../bloc/classroom_state.dart';
import '../widgets/stream_tab.dart';
import '../widgets/classwork_tab.dart';
import '../widgets/people_tab.dart';

/// Detail screen for a classroom
/// Similar to Google Classroom's class detail view with tabs
class ClassroomDetailScreen extends StatelessWidget {
  final String classroomId;

  const ClassroomDetailScreen({super.key, required this.classroomId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          di.sl<ClassroomBloc>()
            ..add(ClassroomLoadRequested(classroomId: classroomId)),
      child: _ClassroomDetailContent(classroomId: classroomId),
    );
  }
}

class _ClassroomDetailContent extends StatefulWidget {
  final String classroomId;

  const _ClassroomDetailContent({required this.classroomId});

  @override
  State<_ClassroomDetailContent> createState() =>
      _ClassroomDetailContentState();
}

class _ClassroomDetailContentState extends State<_ClassroomDetailContent>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _userId = 'demo_user';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      _userId = authState.user.id;
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ClassroomBloc, ClassroomState>(
      listener: (context, state) {
        if (state.successMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.successMessage!),
              backgroundColor: AppColors.success,
            ),
          );
          context.read<ClassroomBloc>().add(const ClassroomErrorCleared());
        }

        if (state.hasError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage!),
              backgroundColor: AppColors.error,
            ),
          );
          context.read<ClassroomBloc>().add(const ClassroomErrorCleared());
        }
      },
      builder: (context, state) {
        if (state.isLoading && state.currentClassroom == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final classroom = state.currentClassroom;
        if (classroom == null) {
          return Scaffold(
            appBar: AppBar(),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64),
                  const SizedBox(height: 16),
                  const Text('Classroom not found'),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: () => context.pop(),
                    child: const Text('Go Back'),
                  ),
                ],
              ),
            ),
          );
        }

        final themeColor = classroom.themeColor != null
            ? Color(int.parse(classroom.themeColor!.replaceFirst('#', '0xFF')))
            : Theme.of(context).colorScheme.primary;

        final isClassTeacher = classroom.teacherId == _userId;

        return Scaffold(
          body: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              SliverAppBar(
                expandedHeight: 180,
                pinned: true,
                backgroundColor: themeColor,
                foregroundColor: Colors.white,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    classroom.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      shadows: [Shadow(blurRadius: 4, color: Colors.black38)],
                    ),
                  ),
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Cover image or color
                      if (classroom.coverImageUrl != null)
                        Image.network(
                          classroom.coverImageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              Container(color: themeColor),
                        )
                      else
                        Container(color: themeColor),
                      // Gradient overlay
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.5),
                            ],
                          ),
                        ),
                      ),
                      // Section info at bottom
                      Positioned(
                        left: 16,
                        bottom: 56,
                        child: Text(
                          [
                            classroom.section,
                            classroom.room,
                          ].where((e) => e != null).join(' • '),
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.9),
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                actions: [
                  // Video call / Join live class button
                  if (state.hasActiveMeeting)
                    IconButton(
                      icon: const Icon(Icons.videocam),
                      tooltip: 'Join Live Class',
                      onPressed: () => _joinLiveClass(context),
                    )
                  else if (isClassTeacher)
                    IconButton(
                      icon: const Icon(Icons.videocam_outlined),
                      tooltip: 'Start Live Class',
                      onPressed: () => _startLiveClass(context),
                    ),
                  // Settings/Options menu
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert),
                    onSelected: (value) => _handleMenuAction(context, value),
                    itemBuilder: (context) => [
                      if (isClassTeacher) ...[
                        const PopupMenuItem(
                          value: 'edit',
                          child: ListTile(
                            leading: Icon(Icons.edit_outlined),
                            title: Text('Edit'),
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'invite',
                          child: ListTile(
                            leading: Icon(Icons.person_add_outlined),
                            title: Text('Invite'),
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'code',
                          child: ListTile(
                            leading: Icon(Icons.qr_code),
                            title: Text('Class Code'),
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'settings',
                          child: ListTile(
                            leading: Icon(Icons.settings_outlined),
                            title: Text('Settings'),
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                        const PopupMenuDivider(),
                        const PopupMenuItem(
                          value: 'archive',
                          child: ListTile(
                            leading: Icon(Icons.archive_outlined),
                            title: Text('Archive'),
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ] else ...[
                        const PopupMenuItem(
                          value: 'unenroll',
                          child: ListTile(
                            leading: Icon(Icons.exit_to_app),
                            title: Text('Unenroll'),
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
              SliverPersistentHeader(
                delegate: _SliverTabBarDelegate(
                  TabBar(
                    controller: _tabController,
                    labelColor: Theme.of(context).colorScheme.primary,
                    unselectedLabelColor: Theme.of(context).colorScheme.outline,
                    indicatorColor: Theme.of(context).colorScheme.primary,
                    tabs: const [
                      Tab(text: 'Stream'),
                      Tab(text: 'Classwork'),
                      Tab(text: 'People'),
                    ],
                  ),
                ),
                pinned: true,
              ),
            ],
            body: TabBarView(
              controller: _tabController,
              children: [
                StreamTab(
                  classroomId: widget.classroomId,
                  isTeacher: isClassTeacher,
                  userId: _userId,
                ),
                ClassworkTab(
                  classroomId: widget.classroomId,
                  classroom: classroom,
                  isTeacher: isClassTeacher,
                ),
                PeopleTab(
                  classroomId: widget.classroomId,
                  isTeacher: isClassTeacher,
                ),
              ],
            ),
          ),
          // FAB for quick actions
          floatingActionButton: isClassTeacher
              ? FloatingActionButton.extended(
                  onPressed: () => _showCreateOptions(context),
                  icon: const Icon(Icons.add),
                  label: const Text('Create'),
                )
              : null,
        );
      },
    );
  }

  void _startLiveClass(BuildContext context) {
    final authState = context.read<AuthBloc>().state;
    String hostName = 'Teacher';
    String? photoUrl;

    if (authState is AuthAuthenticated) {
      hostName = authState.user.displayName;
      photoUrl = authState.user.photoUrl;
    }

    context.read<ClassroomBloc>().add(
      ClassroomLiveClassStartRequested(
        classroomId: widget.classroomId,
        hostId: _userId,
        hostName: hostName,
        hostPhotoUrl: photoUrl,
      ),
    );
  }

  void _joinLiveClass(BuildContext context) {
    final state = context.read<ClassroomBloc>().state;
    if (state.activeMeetingId != null) {
      context.push('/video-call/${state.activeMeetingId}');
    }
  }

  void _handleMenuAction(BuildContext context, String action) {
    final state = context.read<ClassroomBloc>().state;
    final classroom = state.currentClassroom;

    switch (action) {
      case 'edit':
        // TODO: Navigate to edit screen
        break;
      case 'invite':
        _showInviteDialog(context);
        break;
      case 'code':
        _showClassCodeDialog(context, classroom?.code ?? '');
        break;
      case 'settings':
        // TODO: Navigate to settings
        break;
      case 'archive':
        _confirmArchive(context);
        break;
      case 'unenroll':
        _confirmUnenroll(context);
        break;
    }
  }

  void _showInviteDialog(BuildContext context) {
    final state = context.read<ClassroomBloc>().state;
    final code = state.currentClassroom?.code ?? '';

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Invite Students'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Share this code with your students:'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: SelectableText(
                code,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
          FilledButton.icon(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: code));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Code copied to clipboard')),
              );
              Navigator.pop(dialogContext);
            },
            icon: const Icon(Icons.copy),
            label: const Text('Copy Code'),
          ),
        ],
      ),
    );
  }

  void _showClassCodeDialog(BuildContext context, String code) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Class Code'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                code,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 8,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
          FilledButton.icon(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: code));
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Code copied')));
            },
            icon: const Icon(Icons.copy),
            label: const Text('Copy'),
          ),
        ],
      ),
    );
  }

  void _confirmArchive(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Archive Class?'),
        content: const Text(
          'Archived classes can be restored later. '
          'Students and teachers can still view the class but cannot make changes.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<ClassroomBloc>().add(
                ClassroomArchiveRequested(classroomId: widget.classroomId),
              );
            },
            child: const Text('Archive'),
          ),
        ],
      ),
    );
  }

  void _confirmUnenroll(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Unenroll from Class?'),
        content: const Text(
          'You will lose access to all class content. '
          'You can rejoin later with the class code.',
        ),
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
                ClassroomLeaveRequested(
                  classroomId: widget.classroomId,
                  odId: _userId,
                ),
              );
              context.pop(); // Go back to list
            },
            child: const Text('Unenroll'),
          ),
        ],
      ),
    );
  }

  void _showCreateOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.campaign_outlined),
              title: const Text('Announcement'),
              subtitle: const Text('Post a message to the class'),
              onTap: () {
                Navigator.pop(sheetContext);
                // Switch to Stream tab and focus on compose
                _tabController.animateTo(0);
              },
            ),
            ListTile(
              leading: const Icon(Icons.assignment_outlined),
              title: const Text('Assignment'),
              subtitle: const Text('Create a new assignment'),
              onTap: () {
                Navigator.pop(sheetContext);
                // TODO: Navigate to create assignment
              },
            ),
            ListTile(
              leading: const Icon(Icons.quiz_outlined),
              title: const Text('Quiz'),
              subtitle: const Text('Create a quiz with AI'),
              onTap: () {
                Navigator.pop(sheetContext);
                context.push('/create-quiz');
              },
            ),
            ListTile(
              leading: const Icon(Icons.video_call_outlined),
              title: const Text('Live Class'),
              subtitle: const Text('Start a video class now'),
              onTap: () {
                Navigator.pop(sheetContext);
                _startLiveClass(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Delegate for pinned tab bar in sliver
class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar _tabBar;

  _SliverTabBarDelegate(this._tabBar);

  @override
  double get minExtent => _tabBar.preferredSize.height;

  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverTabBarDelegate oldDelegate) {
    return false;
  }
}
