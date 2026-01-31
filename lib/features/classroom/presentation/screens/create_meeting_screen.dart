import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../di/injection_container.dart' as di;
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../bloc/meeting_bloc.dart';
import '../bloc/meeting_event.dart';
import '../bloc/meeting_state.dart';

/// Screen for creating/editing a meeting
class CreateMeetingScreen extends StatelessWidget {
  final String? meetingId; // For editing existing meeting

  const CreateMeetingScreen({super.key, this.meetingId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.sl<MeetingBloc>(),
      child: _CreateMeetingContent(meetingId: meetingId),
    );
  }
}

class _CreateMeetingContent extends StatefulWidget {
  final String? meetingId;

  const _CreateMeetingContent({this.meetingId});

  @override
  State<_CreateMeetingContent> createState() => _CreateMeetingContentState();
}

class _CreateMeetingContentState extends State<_CreateMeetingContent> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  DateTime _selectedDate = DateTime.now().add(const Duration(hours: 1));
  TimeOfDay _selectedTime = TimeOfDay.fromDateTime(
    DateTime.now().add(const Duration(hours: 1)),
  );
  int _durationMinutes = 60;

  String? _selectedLessonId;
  String? _selectedLessonTitle;
  String? _selectedModelId;
  String? _selectedModelTitle;

  bool _isRecordingEnabled = false;
  bool _isChatEnabled = true;
  bool _isScreenShareEnabled = true;

  bool get isEditing => widget.meetingId != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) {
      // Load existing meeting for editing
      context.read<MeetingBloc>().add(
        MeetingLoadByIdRequested(meetingId: widget.meetingId!),
      );
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MeetingBloc, MeetingState>(
      listener: (context, state) {
        // Handle success
        if (state.successMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.successMessage!),
              backgroundColor: AppColors.success,
            ),
          );
          context.pop();
        }

        // Handle error
        if (state.createError != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.createError!),
              backgroundColor: AppColors.error,
            ),
          );
        }

        // Populate form if editing
        if (isEditing &&
            state.currentMeeting != null &&
            _titleController.text.isEmpty) {
          final meeting = state.currentMeeting!;
          _titleController.text = meeting.title;
          _descriptionController.text = meeting.description;
          setState(() {
            _selectedDate = meeting.scheduledStartTime;
            _selectedTime = TimeOfDay.fromDateTime(meeting.scheduledStartTime);
            _durationMinutes = meeting.durationMinutes;
            _selectedLessonId = meeting.lessonId;
            _selectedLessonTitle = meeting.lessonTitle;
            _selectedModelId = meeting.modelId;
            _selectedModelTitle = meeting.modelTitle;
            _isRecordingEnabled = meeting.isRecordingEnabled;
            _isChatEnabled = meeting.isChatEnabled;
            _isScreenShareEnabled = meeting.isScreenShareEnabled;
          });
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Text(isEditing ? 'Edit Class' : 'Create Class'),
          ),
          body: state.isLoadingMeeting
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTitleField(),
                        const SizedBox(height: 16),
                        _buildDescriptionField(),
                        const SizedBox(height: 24),
                        _buildDateTimeSection(),
                        const SizedBox(height: 24),
                        _buildDurationSection(),
                        const SizedBox(height: 24),
                        _buildLinkedContentSection(),
                        const SizedBox(height: 24),
                        _buildOptionsSection(),
                        const SizedBox(height: 32),
                        _buildSubmitButton(state),
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }

  Widget _buildTitleField() {
    return TextFormField(
      controller: _titleController,
      decoration: const InputDecoration(
        labelText: 'Class Title',
        hintText: 'Enter class title',
        prefixIcon: Icon(Icons.title),
        border: OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter a title';
        }
        return null;
      },
    );
  }

  Widget _buildDescriptionField() {
    return TextFormField(
      controller: _descriptionController,
      maxLines: 3,
      decoration: const InputDecoration(
        labelText: 'Description',
        hintText: 'What will you cover in this class?',
        prefixIcon: Icon(Icons.description),
        border: OutlineInputBorder(),
        alignLabelWithHint: true,
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter a description';
        }
        return null;
      },
    );
  }

  Widget _buildDateTimeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Schedule',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _DatePickerField(
                label: 'Date',
                value: _selectedDate,
                onChanged: (date) => setState(() => _selectedDate = date),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _TimePickerField(
                label: 'Time',
                value: _selectedTime,
                onChanged: (time) => setState(() => _selectedTime = time),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDurationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Duration',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: [30, 45, 60, 90, 120].map((mins) {
            final isSelected = _durationMinutes == mins;
            final label = mins < 60
                ? '$mins min'
                : '${mins ~/ 60}h${mins % 60 > 0 ? ' ${mins % 60}m' : ''}';
            return ChoiceChip(
              label: Text(label),
              selected: isSelected,
              onSelected: (_) => setState(() => _durationMinutes = mins),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildLinkedContentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Linked Content (Optional)',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          'Link a lesson or 3D model to discuss in class',
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _selectLesson,
                icon: const Icon(Icons.menu_book),
                label: Text(_selectedLessonTitle ?? 'Select Lesson'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _selectModel,
                icon: const Icon(Icons.view_in_ar),
                label: Text(_selectedModelTitle ?? 'Select Model'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildOptionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Options',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SwitchListTile(
          title: const Text('Enable Recording'),
          subtitle: const Text('Record the class for later viewing'),
          value: _isRecordingEnabled,
          onChanged: (v) => setState(() => _isRecordingEnabled = v),
          contentPadding: EdgeInsets.zero,
        ),
        SwitchListTile(
          title: const Text('Enable Chat'),
          subtitle: const Text('Allow participants to send messages'),
          value: _isChatEnabled,
          onChanged: (v) => setState(() => _isChatEnabled = v),
          contentPadding: EdgeInsets.zero,
        ),
        SwitchListTile(
          title: const Text('Enable Screen Sharing'),
          subtitle: const Text('Allow host to share screen'),
          value: _isScreenShareEnabled,
          onChanged: (v) => setState(() => _isScreenShareEnabled = v),
          contentPadding: EdgeInsets.zero,
        ),
      ],
    );
  }

  Widget _buildSubmitButton(MeetingState state) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        onPressed: state.isCreating ? null : _submitForm,
        icon: state.isCreating
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Icon(isEditing ? Icons.save : Icons.video_call),
        label: Text(
          state.isCreating
              ? 'Saving...'
              : (isEditing ? 'Save Changes' : 'Create Class'),
        ),
      ),
    );
  }

  void _selectLesson() {
    // TODO: Show lesson picker dialog
    // For now, just set a demo value
    setState(() {
      _selectedLessonId = 'lesson_net_1';
      _selectedLessonTitle = 'Network Fundamentals';
    });
  }

  void _selectModel() {
    // TODO: Show model picker dialog
    // For now, just set a demo value
    setState(() {
      _selectedModelId = 'model_router_1';
      _selectedModelTitle = 'Network Router';
    });
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;

    final authState = context.read<AuthBloc>().state;
    String hostId = 'demo_user';
    String hostName = 'Demo Teacher';
    String? hostPhotoUrl;

    if (authState is AuthAuthenticated) {
      hostId = authState.user.id;
      hostName = authState.user.displayName;
      hostPhotoUrl = authState.user.photoUrl;
    }

    final scheduledTime = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    if (isEditing) {
      // TODO: Update existing meeting
    } else {
      context.read<MeetingBloc>().add(
        MeetingCreateRequested(
          title: _titleController.text.trim(),
          description: _descriptionController.text.trim(),
          hostId: hostId,
          hostName: hostName,
          hostPhotoUrl: hostPhotoUrl,
          scheduledStartTime: scheduledTime,
          durationMinutes: _durationMinutes,
          lessonId: _selectedLessonId,
          lessonTitle: _selectedLessonTitle,
          modelId: _selectedModelId,
          modelTitle: _selectedModelTitle,
          isRecordingEnabled: _isRecordingEnabled,
          isChatEnabled: _isChatEnabled,
          isScreenShareEnabled: _isScreenShareEnabled,
        ),
      );
    }
  }
}

/// Date picker field widget
class _DatePickerField extends StatelessWidget {
  final String label;
  final DateTime value;
  final ValueChanged<DateTime> onChanged;

  const _DatePickerField({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          initialDate: value,
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 365)),
        );
        if (date != null) onChanged(date);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: const Icon(Icons.calendar_today),
          border: const OutlineInputBorder(),
        ),
        child: Text(DateFormat('MMM d, yyyy').format(value)),
      ),
    );
  }
}

/// Time picker field widget
class _TimePickerField extends StatelessWidget {
  final String label;
  final TimeOfDay value;
  final ValueChanged<TimeOfDay> onChanged;

  const _TimePickerField({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final time = await showTimePicker(context: context, initialTime: value);
        if (time != null) onChanged(time);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: const Icon(Icons.access_time),
          border: const OutlineInputBorder(),
        ),
        child: Text(value.format(context)),
      ),
    );
  }
}
