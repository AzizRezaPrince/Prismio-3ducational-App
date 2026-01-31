import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/classroom_entity.dart';
import '../bloc/classroom_bloc.dart';
import '../bloc/classroom_state.dart';

/// People tab showing teachers and students in the classroom
class PeopleTab extends StatelessWidget {
  final String classroomId;
  final bool isTeacher;

  const PeopleTab({
    super.key,
    required this.classroomId,
    required this.isTeacher,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ClassroomBloc, ClassroomState>(
      builder: (context, state) {
        final teachers = state.teachers;
        final students = state.students;
        final isLoading =
            state.loadingState == ClassroomLoadingState.loadingMembers;

        if (isLoading && state.members.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Teachers Section
            _buildSectionHeader(
              context,
              title: 'Teachers',
              count: teachers.length,
              actionLabel: isTeacher ? 'Invite' : null,
              onAction: isTeacher
                  ? () => _showInviteTeacherDialog(context)
                  : null,
            ),
            const SizedBox(height: 8),
            if (teachers.isEmpty)
              _buildEmptyState(context, 'No teachers')
            else
              ...teachers.map(
                (member) => _buildMemberTile(
                  context,
                  member: member,
                  isTeacher: true,
                  canRemove: false, // Can't remove teachers
                ),
              ),
            const SizedBox(height: 24),

            // Students Section
            _buildSectionHeader(
              context,
              title: 'Students',
              count: students.length,
              actionLabel: isTeacher ? 'Invite' : null,
              onAction: isTeacher
                  ? () => _showInviteStudentDialog(context)
                  : null,
            ),
            const SizedBox(height: 8),
            if (students.isEmpty)
              _buildEmptyState(
                context,
                isTeacher
                    ? 'No students enrolled yet. Share the class code to invite students.'
                    : 'No students enrolled yet',
              )
            else
              ...students.map(
                (member) => _buildMemberTile(
                  context,
                  member: member,
                  isTeacher: false,
                  canRemove: this.isTeacher,
                ),
              ),

            const SizedBox(height: 80),
          ],
        );
      },
    );
  }

  Widget _buildSectionHeader(
    BuildContext context, {
    required String title,
    required int count,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return Row(
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text('$count', style: Theme.of(context).textTheme.bodySmall),
        ),
        const Spacer(),
        if (actionLabel != null && onAction != null)
          TextButton.icon(
            onPressed: onAction,
            icon: const Icon(Icons.person_add_outlined, size: 18),
            label: Text(actionLabel),
          ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context, String message) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Text(
        message,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: Theme.of(context).colorScheme.outline,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildMemberTile(
    BuildContext context, {
    required ClassroomMemberEntity member,
    required bool isTeacher,
    required bool canRemove,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: member.userPhotoUrl != null
              ? NetworkImage(member.userPhotoUrl!)
              : null,
          child: member.userPhotoUrl == null
              ? Text(
                  member.userName[0].toUpperCase(),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                )
              : null,
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(member.userName, overflow: TextOverflow.ellipsis),
            ),
            if (member.role == ClassroomMemberRole.teacher ||
                member.role == ClassroomMemberRole.coTeacher)
              Container(
                margin: const EdgeInsets.only(left: 8),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  member.role == ClassroomMemberRole.coTeacher
                      ? 'Co-Teacher'
                      : 'Teacher',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              member.userEmail,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.outline,
              ),
            ),
            if (!isTeacher && member.totalMeetingsAttended > 0) ...[
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: 14,
                    color: _getAttendanceColor(
                      member.getAttendancePercentage(10),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${member.getAttendancePercentage(10).toStringAsFixed(0)}% attendance',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: _getAttendanceColor(
                        member.getAttendancePercentage(10),
                      ),
                    ),
                  ),
                  if (member.averageQuizScore != null) ...[
                    const SizedBox(width: 16),
                    Icon(
                      Icons.quiz_outlined,
                      size: 14,
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${member.averageQuizScore!.toStringAsFixed(0)}% avg',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ],
              ),
            ],
          ],
        ),
        trailing: canRemove
            ? PopupMenuButton<String>(
                icon: Icon(
                  Icons.more_vert,
                  color: Theme.of(context).colorScheme.outline,
                ),
                onSelected: (value) {
                  switch (value) {
                    case 'email':
                      // TODO: Open email client
                      break;
                    case 'remove':
                      _confirmRemoveMember(context, member);
                      break;
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'email',
                    child: ListTile(
                      leading: Icon(Icons.email_outlined),
                      title: Text('Email'),
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'remove',
                    child: ListTile(
                      leading: Icon(
                        Icons.person_remove_outlined,
                        color: Colors.red,
                      ),
                      title: Text(
                        'Remove',
                        style: TextStyle(color: Colors.red),
                      ),
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ],
              )
            : null,
      ),
    );
  }

  Color _getAttendanceColor(double percentage) {
    if (percentage >= 90) return Colors.green;
    if (percentage >= 75) return Colors.orange;
    return Colors.red;
  }

  void _confirmRemoveMember(
    BuildContext context,
    ClassroomMemberEntity member,
  ) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Remove Student?'),
        content: Text(
          'Are you sure you want to remove ${member.userName} from this class?',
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
              // TODO: Dispatch remove member event
            },
            child: const Text('Remove'),
          ),
        ],
      ),
    );
  }

  void _showInviteTeacherDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Invite Co-Teacher'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'Email Address',
                hintText: 'teacher@school.edu',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              // TODO: Send invite
            },
            child: const Text('Invite'),
          ),
        ],
      ),
    );
  }

  void _showInviteStudentDialog(BuildContext context) {
    final state = context.read<ClassroomBloc>().state;
    final code = state.currentClassroom?.code ?? '';

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Invite Students'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Share this class code with your students:'),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: SelectableText(
                  code,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Or invite via email:',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Email Address',
                hintText: 'student@school.edu',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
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
              // TODO: Copy code to clipboard
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Code copied to clipboard')),
              );
            },
            icon: const Icon(Icons.copy),
            label: const Text('Copy Code'),
          ),
        ],
      ),
    );
  }
}
