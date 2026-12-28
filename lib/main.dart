import 'package:flutter/material.dart';

void main() {
  runApp(const TaskFlowApp());
}

class TaskFlowApp extends StatelessWidget {
  const TaskFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TaskFlow',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('TaskFlow'),
        ),
        body: const Center(
          child: Text('Welcome to TaskFlow!'),
        ),
      ),
    );
  }
}