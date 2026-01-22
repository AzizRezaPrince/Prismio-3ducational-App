import 'package:flutter/material.dart';

class ClassDetailScreen extends StatelessWidget {
  const ClassDetailScreen({required this.id, Key? key}) : super(key: key);
  
  final String id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ClassDetailScreen')),
      body: const Center(child: Text('TODO: Implement ClassDetailScreen')),
    );
  }
}
