import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/classroom_bloc.dart';
import '../bloc/classroom_event.dart';
import '../bloc/classroom_state.dart';

/// Dialog for joining a classroom using an invite code
class JoinClassroomDialog extends StatefulWidget {
  final String userId;
  final String userName;
  final String userEmail;
  final String? userPhotoUrl;

  const JoinClassroomDialog({
    super.key,
    required this.userId,
    required this.userName,
    required this.userEmail,
    this.userPhotoUrl,
  });

  @override
  State<JoinClassroomDialog> createState() => _JoinClassroomDialogState();
}

class _JoinClassroomDialogState extends State<JoinClassroomDialog> {
  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();
  bool _isPreviewMode = true;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  void _previewClass() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<ClassroomBloc>().add(
        ClassroomPreviewRequested(
          code: _codeController.text.trim().toUpperCase(),
        ),
      );
    }
  }

  void _joinClass() {
    context.read<ClassroomBloc>().add(
      ClassroomJoinRequested(
        code: _codeController.text.trim().toUpperCase(),
        odId: widget.userId,
        userName: widget.userName,
        userEmail: widget.userEmail,
        userPhotoUrl: widget.userPhotoUrl,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ClassroomBloc, ClassroomState>(
      listener: (context, state) {
        // If preview loaded, switch to preview mode
        if (state.previewClassroom != null && _isPreviewMode) {
          setState(() => _isPreviewMode = false);
        }

        // If successfully joined, close dialog
        if (state.successMessage != null &&
            state.successMessage!.contains('Joined')) {
          Navigator.of(context).pop();
        }
      },
      builder: (context, state) {
        final isLoading =
            state.loadingState == ClassroomLoadingState.loading ||
            state.loadingState == ClassroomLoadingState.joiningClassroom;

        return AlertDialog(
          title: Text(_isPreviewMode ? 'Join Class' : 'Confirm Join'),
          content: SingleChildScrollView(
            child: _isPreviewMode
                ? _buildCodeEntryContent(state, isLoading)
                : _buildPreviewContent(state, isLoading),
          ),
          actions: [
            TextButton(
              onPressed: isLoading ? null : () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            if (_isPreviewMode)
              FilledButton(
                onPressed: isLoading ? null : _previewClass,
                child: isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Continue'),
              )
            else
              FilledButton(
                onPressed: isLoading ? null : _joinClass,
                child: isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Join'),
              ),
          ],
        );
      },
    );
  }

  Widget _buildCodeEntryContent(ClassroomState state, bool isLoading) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ask your teacher for the class code, then enter it here.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          TextFormField(
            controller: _codeController,
            decoration: const InputDecoration(
              labelText: 'Class Code',
              hintText: 'e.g., PHYS101',
              prefixIcon: Icon(Icons.vpn_key_outlined),
              border: OutlineInputBorder(),
            ),
            textCapitalization: TextCapitalization.characters,
            enabled: !isLoading,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter a class code';
              }
              if (value.trim().length < 4) {
                return 'Code must be at least 4 characters';
              }
              return null;
            },
            onFieldSubmitted: (_) => _previewClass(),
          ),
          if (state.hasError) ...[
            const SizedBox(height: 16),
            Text(
              state.errorMessage!,
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
                fontSize: 12,
              ),
            ),
          ],
          const SizedBox(height: 16),
          Text(
            'To sign in with a class code:',
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(height: 8),
          _buildBulletPoint('Use an authorized account'),
          _buildBulletPoint('Use a class code with 5-7 letters or numbers'),
          _buildBulletPoint('Make sure the code is entered correctly'),
        ],
      ),
    );
  }

  Widget _buildPreviewContent(ClassroomState state, bool isLoading) {
    final classroom = state.previewClassroom;

    if (classroom == null) {
      return const Center(child: Text('Unable to load class preview'));
    }

    final themeColor = classroom.themeColor != null
        ? Color(int.parse(classroom.themeColor!.replaceFirst('#', '0xFF')))
        : Theme.of(context).colorScheme.primary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Class preview card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: themeColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: themeColor.withValues(alpha: 0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: themeColor,
                    child: Text(
                      classroom.title[0].toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          classroom.title,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          classroom.subject,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.outline,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(height: 24),
              _buildPreviewRow(
                icon: Icons.person_outline,
                label: 'Teacher',
                value: classroom.teacherName,
              ),
              if (classroom.section != null)
                _buildPreviewRow(
                  icon: Icons.group_outlined,
                  label: 'Section',
                  value: classroom.section!,
                ),
              if (classroom.room != null)
                _buildPreviewRow(
                  icon: Icons.room_outlined,
                  label: 'Room',
                  value: classroom.room!,
                ),
              _buildPreviewRow(
                icon: Icons.people_outline,
                label: 'Students',
                value: '${classroom.studentCount} enrolled',
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'You are joining as:',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: CircleAvatar(child: Text(widget.userName[0].toUpperCase())),
          title: Text(widget.userName),
          subtitle: Text(widget.userEmail),
        ),
        const SizedBox(height: 8),
        TextButton.icon(
          onPressed: () => setState(() => _isPreviewMode = true),
          icon: const Icon(Icons.arrow_back),
          label: const Text('Use a different code'),
        ),
      ],
    );
  }

  Widget _buildPreviewRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Theme.of(context).colorScheme.outline),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.outline,
            ),
          ),
          Expanded(
            child: Text(value, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• '),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}
