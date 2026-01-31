import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../di/injection_container.dart' as di;
import '../../../../navigation/app_router.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../domain/entities/meeting_entity.dart';
import '../bloc/meeting_bloc.dart';
import '../bloc/meeting_event.dart';
import '../bloc/meeting_state.dart';
import '../widgets/meeting_card.dart';

/// Screen showing list of scheduled classes/meetings
class ClassListScreen extends StatelessWidget {
  const ClassListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.sl<MeetingBloc>(),
      child: const _ClassListContent(),
    );
  }
}

class _ClassListContent extends StatefulWidget {
  const _ClassListContent();

  @override
  State<_ClassListContent> createState() => _ClassListContentState();
}

class _ClassListContentState extends State<_ClassListContent>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String? _userId;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadMeetings();
  }

  void _loadMeetings() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      _userId = authState.user.id;
    } else {
      _userId = 'demo_user';
    }

    context.read<MeetingBloc>()
      ..add(MeetingLoadUpcomingRequested(odId: _userId!))
      ..add(MeetingLoadPastRequested(odId: _userId!))
      ..add(const MeetingLoadLiveRequested());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthBloc>().state;
    final isTeacher =
        authState is AuthAuthenticated && authState.user.canManageContent;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Online Classes'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Upcoming'),
            Tab(text: 'Live'),
            Tab(text: 'Past'),
          ],
        ),
        actions: [
          if (isTeacher)
            IconButton(
              icon: const Icon(Icons.add),
              tooltip: 'Create Class',
              onPressed: () => context.push(Routes.createMeeting),
            ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _UpcomingTab(userId: _userId ?? 'demo_user'),
          const _LiveTab(),
          _PastTab(userId: _userId ?? 'demo_user'),
        ],
      ),
      floatingActionButton: isTeacher
          ? FloatingActionButton.extended(
              onPressed: () => context.push(Routes.createMeeting),
              icon: const Icon(Icons.video_call),
              label: const Text('New Class'),
            )
          : null,
    );
  }
}

/// Upcoming meetings tab
class _UpcomingTab extends StatelessWidget {
  final String userId;

  const _UpcomingTab({required this.userId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MeetingBloc, MeetingState>(
      buildWhen: (prev, curr) =>
          prev.upcomingMeetings != curr.upcomingMeetings ||
          prev.isLoadingUpcoming != curr.isLoadingUpcoming ||
          prev.upcomingError != curr.upcomingError,
      builder: (context, state) {
        if (state.isLoadingUpcoming) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.upcomingError != null) {
          return _buildError(context, state.upcomingError!, () {
            context.read<MeetingBloc>().add(
              MeetingLoadUpcomingRequested(odId: userId),
            );
          });
        }

        if (state.upcomingMeetings.isEmpty) {
          return _buildEmpty(
            context,
            'No upcoming classes',
            'Classes you\'re enrolled in will appear here',
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            context.read<MeetingBloc>().add(
              MeetingLoadUpcomingRequested(odId: userId),
            );
          },
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: state.upcomingMeetings.length,
            itemBuilder: (context, index) {
              final meeting = state.upcomingMeetings[index];
              return MeetingCard(
                meeting: meeting,
                onTap: () => _openMeetingDetail(context, meeting),
                onJoin: meeting.canJoin
                    ? () => _joinMeeting(context, meeting)
                    : null,
              );
            },
          ),
        );
      },
    );
  }
}

/// Live meetings tab
class _LiveTab extends StatelessWidget {
  const _LiveTab();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MeetingBloc, MeetingState>(
      buildWhen: (prev, curr) =>
          prev.liveMeetings != curr.liveMeetings ||
          prev.isLoadingLive != curr.isLoadingLive ||
          prev.liveError != curr.liveError,
      builder: (context, state) {
        if (state.isLoadingLive) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.liveError != null) {
          return _buildError(context, state.liveError!, () {
            context.read<MeetingBloc>().add(const MeetingLoadLiveRequested());
          });
        }

        if (state.liveMeetings.isEmpty) {
          return _buildEmpty(
            context,
            'No live classes',
            'Live classes will appear here when they start',
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            context.read<MeetingBloc>().add(const MeetingLoadLiveRequested());
          },
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: state.liveMeetings.length,
            itemBuilder: (context, index) {
              final meeting = state.liveMeetings[index];
              return MeetingCard(
                meeting: meeting,
                onTap: () => _openMeetingDetail(context, meeting),
                onJoin: () => _joinMeeting(context, meeting),
              );
            },
          ),
        );
      },
    );
  }
}

/// Past meetings tab
class _PastTab extends StatelessWidget {
  final String userId;

  const _PastTab({required this.userId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MeetingBloc, MeetingState>(
      buildWhen: (prev, curr) =>
          prev.pastMeetings != curr.pastMeetings ||
          prev.isLoadingPast != curr.isLoadingPast ||
          prev.pastError != curr.pastError,
      builder: (context, state) {
        if (state.isLoadingPast) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.pastError != null) {
          return _buildError(context, state.pastError!, () {
            context.read<MeetingBloc>().add(
              MeetingLoadPastRequested(odId: userId),
            );
          });
        }

        if (state.pastMeetings.isEmpty) {
          return _buildEmpty(
            context,
            'No past classes',
            'Your completed classes will appear here',
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            context.read<MeetingBloc>().add(
              MeetingLoadPastRequested(odId: userId),
            );
          },
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: state.pastMeetings.length,
            itemBuilder: (context, index) {
              final meeting = state.pastMeetings[index];
              return MeetingCard(
                meeting: meeting,
                showJoinButton: false,
                onTap: () => _openMeetingDetail(context, meeting),
              );
            },
          ),
        );
      },
    );
  }
}

// Helper functions
void _openMeetingDetail(BuildContext context, MeetingEntity meeting) {
  context.push('${Routes.meetingDetail}/${meeting.id}');
}

void _joinMeeting(BuildContext context, MeetingEntity meeting) {
  context.push('${Routes.videoCall}/${meeting.id}');
}

Widget _buildError(BuildContext context, String message, VoidCallback onRetry) {
  return Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: AppColors.error),
          const SizedBox(height: 16),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
          ),
        ],
      ),
    ),
  );
}

Widget _buildEmpty(BuildContext context, String title, String subtitle) {
  return Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.video_camera_front_outlined,
            size: 64,
            color: AppColors.textTertiary,
          ),
          const SizedBox(height: 16),
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
          ),
        ],
      ),
    ),
  );
}
