import 'package:flutter/material.dart';

class AddEditQuizScreen extends StatelessWidget {
  const AddEditQuizScreen({this.id, Key? key}) : super(key: key);

  final String? id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AddEditQuizScreen')),
      body: const Center(child: Text('TODO: Implement AddEditQuizScreen')),
    );
  }
}
