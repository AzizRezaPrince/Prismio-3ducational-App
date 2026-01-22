import 'package:flutter/material.dart';

class AddEditLessonScreen extends StatelessWidget {
  const AddEditLessonScreen({this.id, Key? key}) : super(key: key);

  final String? id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AddEditLessonScreen')),
      body: const Center(child: Text('TODO: Implement AddEditLessonScreen')),
    );
  }
}
