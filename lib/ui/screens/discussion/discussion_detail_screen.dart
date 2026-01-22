import 'package:flutter/material.dart';

class DiscussionDetailScreen extends StatelessWidget {
  const DiscussionDetailScreen({required this.id, Key? key}) : super(key: key);
  
  final String id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DiscussionDetailScreen')),
      body: const Center(child: Text('TODO: Implement DiscussionDetailScreen')),
    );
  }
}
