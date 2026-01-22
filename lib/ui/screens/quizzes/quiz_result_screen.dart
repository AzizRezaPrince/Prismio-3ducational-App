import 'package:flutter/material.dart';

class QuizResultScreen extends StatelessWidget {
  const QuizResultScreen({required this.id, required this.attemptId, Key? key}) : super(key: key);

  final String id;
  final String attemptId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QuizResultScreen')),
      body: const Center(child: Text('TODO: Implement QuizResultScreen')),
    );
  }
}
