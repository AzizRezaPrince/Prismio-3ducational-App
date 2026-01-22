import 'package:flutter/material.dart';

class QuizDetailScreen extends StatelessWidget {
  const QuizDetailScreen({required this.id, Key? key}) : super(key: key);
  
  final String id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QuizDetailScreen')),
      body: const Center(child: Text('TODO: Implement QuizDetailScreen')),
    );
  }
}
