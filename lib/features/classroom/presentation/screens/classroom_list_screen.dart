import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../di/injection_container.dart' as di;
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../domain/entities/classroom_entity.dart';
import '../bloc/classroom_bloc.dart';
import '../bloc/classroom_event.dart';
import '../bloc/classroom_state.dart';
import '../widgets/classroom_card.dart';
import 'join_classroom_dialog.dart';
import 'create_classroom_dialog.dart';

/// Screen showing the list of classrooms (Teaching + Enrolled)
/// Similar to Google Classroom home screen
class ClassroomListScreen extends StatelessWidget {
  const ClassroomListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.sl<ClassroomBloc>(),
      child: const _ClassroomListContent(),
    );
  }
}

class _ClassroomListContent extends StatefulWidget {
  const _ClassroomListContent();

  @override
  State<_ClassroomListContent> createState() => _ClassroomListContentState();
}

class _ClassroomListContentState extends State<_ClassroomListContent>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _userId = 'demo_user';
  String _userName = 'Demo User';
  String _userEmail = 'demo@example.com';
  bool _isTeacher = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadUserInfo();
    _loadClassrooms();
  }

  void _loadUserInfo() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      _userId = authState.user.id;
      _userName = authState.user.displayName;
      _userEmail = authState.user.email;
      _isTeacher = authState.user.canManageContent;
    }
  }

  void _loadClassrooms() {
    context.read<ClassroomBloc>().add(ClassroomAllLoadRequested(odId: _userId));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _showJoinClassDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) => BlocProvider.value(
        value: context.read<ClassroomBloc>(),
        child: JoinClassroomDialog(
          userId: _userId,
          userName: _userName,
          userEmail: _userEmail,
        ),
      ),
    );
  }

  void _showCreateClassDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) => BlocProvider.value(
        value: context.read<ClassroomBloc>(),
        child: CreateClassroomDialog(
          teacherId: _userId,
          teacherName: _userName,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Classrooms'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Enrolled'),
            Tab(text: 'Teaching'),
          ],
        ),
        actions: [
          // Join class button (for all users)
          IconButton(
            icon: const Icon(Icons.person_add_outlined),
            tooltip: 'Join Class',
            onPressed: _showJoinClassDialog,
          ),
          // Create class button (for teachers only)
          if (_isTeacher)
            IconButton(
              icon: const Icon(Icons.add),
              tooltip: 'Create Class',
              onPressed: _showCreateClassDialog,
            ),
          // Overflow menu
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              switch (value) {
                case 'refresh':
                  _loadClassrooms();
                  break;
                case 'archived':
                  // Navigate to archived classrooms
                  break;
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'refresh',
                child: ListTile(
                  leading: Icon(Icons.refresh),
                  title: Text('Refresh'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const PopupMenuItem(
                value: 'archived',
                child: ListTile(
                  leading: Icon(Icons.archive_outlined),
                  title: Text('Archived Classes'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        ],
      ),
      body: BlocConsumer<ClassroomBloc, ClassroomState>(
        listener: (context, state) {
          // Show success messages
          if (state.successMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.successMessage!),
                backgroundColor: AppColors.success,
              ),
            );
            context.read<ClassroomBloc>().add(const ClassroomErrorCleared());
          }

          // Show error messages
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
          if (state.isLoading && state.allClassrooms.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return TabBarView(
            controller: _tabController,
            children: [
              // Enrolled Tab
              _buildClassroomList(
                classrooms: state.enrolledClassrooms,
                emptyMessage: 'No enrolled classes',
                emptySubtext: 'Join a class with a code from your teacher',
                emptyIcon: Icons.school_outlined,
                onEmpty: _showJoinClassDialog,
                emptyButtonText: 'Join a Class',
              ),
              // Teaching Tab
              _buildClassroomList(
                classrooms: state.teachingClassrooms,
                emptyMessage: 'No classes yet',
                emptySubtext: 'Create a class to get started',
                emptyIcon: Icons.class_outlined,
                onEmpty: _isTeacher ? _showCreateClassDialog : null,
                emptyButtonText: 'Create a Class',
              ),
            ],
          );
        },
      ),
      // FAB for quick actions
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isTeacher ? _showCreateClassDialog : _showJoinClassDialog,
        icon: Icon(_isTeacher ? Icons.add : Icons.person_add),
        label: Text(_isTeacher ? 'Create' : 'Join'),
      ),
    );
  }

  Widget _buildClassroomList({
    required List<ClassroomEntity> classrooms,
    required String emptyMessage,
    required String emptySubtext,
    required IconData emptyIcon,
    VoidCallback? onEmpty,
    String? emptyButtonText,
  }) {
    if (classrooms.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              emptyIcon,
              size: 72,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 16),
            Text(emptyMessage, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              emptySubtext,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.outline,
              ),
              textAlign: TextAlign.center,
            ),
            if (onEmpty != null && emptyButtonText != null) ...[
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: onEmpty,
                icon: const Icon(Icons.add),
                label: Text(emptyButtonText),
              ),
            ],
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        _loadClassrooms();
        await Future.delayed(const Duration(milliseconds: 500));
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: classrooms.length,
        itemBuilder: (context, index) {
          final classroom = classrooms[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: ClassroomCard(
              classroom: classroom,
              onTap: () {
                context.push('/classroom/${classroom.id}');
              },
            ),
          );
        },
      ),
    );
  }
}
