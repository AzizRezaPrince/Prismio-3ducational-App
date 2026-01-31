/// Example: Teacher Dashboard Implementation
/// This shows how to use the integrated backend with TeacherBloc and TeacherAPIClient

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../bloc/teacher_bloc.dart';

// This is a reference example - copy patterns to your actual teacher screens

class TeacherDashboardExample extends StatefulWidget {
  const TeacherDashboardExample({Key? key}) : super(key: key);

  @override
  State<TeacherDashboardExample> createState() =>
      _TeacherDashboardExampleState();
}

class _TeacherDashboardExampleState extends State<TeacherDashboardExample> {
  late String teacherId;

  @override
  void initState() {
    super.initState();
    _loadTeacherData();
  }

  void _loadTeacherData() {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      teacherId = user.uid;
      // Load dashboard after widget is ready
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<TeacherBloc>().add(
          GetTeacherDashboardRequested(teacherId: teacherId),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TeacherBloc, TeacherState>(
      listener: (context, state) {
        if (state is TeacherError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Error: ${state.message}')));
        }
      },
      child: BlocBuilder<TeacherBloc, TeacherState>(
        builder: (context, state) {
          if (state is TeacherLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is DashboardLoaded) {
            final dashboard = state.dashboardData;
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Dashboard Header
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Teacher Dashboard',
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Total Classes: ${dashboard['total_classrooms'] ?? 0}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  // Stats Cards
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: GridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        _buildStatCard(
                          'Classrooms',
                          '${dashboard['total_classrooms'] ?? 0}',
                          Colors.blue,
                        ),
                        _buildStatCard(
                          'Students',
                          '${dashboard['total_students'] ?? 0}',
                          Colors.green,
                        ),
                        _buildStatCard(
                          'Lessons',
                          '${dashboard['total_lessons'] ?? 0}',
                          Colors.orange,
                        ),
                        _buildStatCard(
                          'Quizzes',
                          '${dashboard['total_quizzes'] ?? 0}',
                          Colors.purple,
                        ),
                      ],
                    ),
                  ),
                  // Recent Activity
                  if (dashboard['recent_activity'] != null) ...[
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        'Recent Activity',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: dashboard['recent_activity'].length,
                        itemBuilder: (context, index) {
                          final activity = dashboard['recent_activity'][index];
                          return ListTile(
                            title: Text(activity['type'] ?? 'Unknown'),
                            subtitle: Text(
                              activity['student_name'] ?? 'Anonymous',
                            ),
                            trailing: Text(activity['timestamp'] ?? ''),
                          );
                        },
                      ),
                    ),
                  ],
                ],
              ),
            );
          }

          return const Center(child: Text('No data loaded'));
        },
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Card(
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}

/// Example: Create Classroom Implementation
class CreateClassroomExample extends StatefulWidget {
  const CreateClassroomExample({Key? key}) : super(key: key);

  @override
  State<CreateClassroomExample> createState() => _CreateClassroomExampleState();
}

class _CreateClassroomExampleState extends State<CreateClassroomExample> {
  final _formKey = GlobalKey<FormState>();
  late String teacherId;
  String _subject = '';
  String _gradeLevel = '';
  int _capacity = 30;

  @override
  void initState() {
    super.initState();
    teacherId = FirebaseAuth.instance.currentUser?.uid ?? '';
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      context.read<TeacherBloc>().add(
        CreateClassroomRequested(
          teacherId: teacherId,
          classroomData: {
            'subject': _subject,
            'grade_level': _gradeLevel,
            'capacity': _capacity,
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TeacherBloc, TeacherState>(
      listener: (context, state) {
        if (state is ClassroomCreated) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Classroom created! Code: ${state.classroomData['class_code']}',
              ),
            ),
          );
          Navigator.pop(context);
        }
        if (state is TeacherError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Error: ${state.message}')));
        }
      },
      child: BlocBuilder<TeacherBloc, TeacherState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(title: const Text('Create Classroom')),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      decoration: const InputDecoration(labelText: 'Subject'),
                      validator: (value) => value!.isEmpty ? 'Required' : null,
                      onSaved: (value) => _subject = value!,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Grade Level',
                      ),
                      validator: (value) => value!.isEmpty ? 'Required' : null,
                      onSaved: (value) => _gradeLevel = value!,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      decoration: const InputDecoration(labelText: 'Capacity'),
                      keyboardType: TextInputType.number,
                      initialValue: _capacity.toString(),
                      onSaved: (value) => _capacity = int.parse(value ?? '30'),
                    ),
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: state is TeacherLoading ? null : _submitForm,
                        child: state is TeacherLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(),
                              )
                            : const Text('Create Classroom'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Example: Get Classrooms Implementation
class ClassroomsListExample extends StatefulWidget {
  const ClassroomsListExample({Key? key}) : super(key: key);

  @override
  State<ClassroomsListExample> createState() => _ClassroomsListExampleState();
}

class _ClassroomsListExampleState extends State<ClassroomsListExample> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final teacherId = FirebaseAuth.instance.currentUser?.uid ?? '';
      context.read<TeacherBloc>().add(
        GetTeacherClassroomsRequested(teacherId: teacherId),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TeacherBloc, TeacherState>(
      builder: (context, state) {
        if (state is TeacherLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is ClassroomsLoaded) {
          return ListView.builder(
            itemCount: state.classrooms.length,
            itemBuilder: (context, index) {
              final classroom = state.classrooms[index];
              return ListTile(
                title: Text(classroom['subject'] ?? 'Classroom'),
                subtitle: Text('Code: ${classroom['class_code']}'),
                trailing: Text('${classroom['student_count'] ?? 0} students'),
                onTap: () {
                  // Navigate to classroom details
                },
              );
            },
          );
        }

        if (state is TeacherError) {
          return Center(child: Text('Error: ${state.message}'));
        }

        return const Center(child: Text('No classrooms'));
      },
    );
  }
}
