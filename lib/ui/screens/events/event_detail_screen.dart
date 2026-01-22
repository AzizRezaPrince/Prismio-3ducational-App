import 'package:flutter/material.dart';

class EventDetailScreen extends StatelessWidget {
  const EventDetailScreen({required this.id, Key? key}) : super(key: key);
  
  final String id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('EventDetailScreen')),
      body: const Center(child: Text('TODO: Implement EventDetailScreen')),
    );
  }
}
