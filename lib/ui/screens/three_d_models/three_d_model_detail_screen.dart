import 'package:flutter/material.dart';

class ThreeDModelDetailScreen extends StatelessWidget {
  const ThreeDModelDetailScreen({required this.id, Key? key}) : super(key: key);
  
  final String id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ThreeDModelDetailScreen')),
      body: const Center(child: Text('TODO: Implement ThreeDModelDetailScreen')),
    );
  }
}
