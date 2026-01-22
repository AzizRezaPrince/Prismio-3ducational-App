import 'package:flutter/material.dart';

class LessonViewerScreen extends StatelessWidget {
  const LessonViewerScreen({required this.id, Key? key}) : super(key: key);
  
  final String id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LessonViewerScreen')),
      body: const Center(child: Text('TODO: Implement LessonViewerScreen')),
    );
  }
}
