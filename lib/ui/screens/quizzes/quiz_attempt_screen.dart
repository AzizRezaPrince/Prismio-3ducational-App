import 'package:flutter/material.dart';

class QuizAttemptScreen extends StatelessWidget {
  const QuizAttemptScreen({required this.id, Key? key}) : super(key: key);
  
  final String id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QuizAttemptScreen')),
      body: const Center(child: Text('TODO: Implement QuizAttemptScreen')),
    );
  }
}
