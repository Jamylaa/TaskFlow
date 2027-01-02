
import 'package:flutter/material.dart';
import 'package:taskflow/features/dashboard/presentation/screens/dashboard_screen.dart';

import 'core/theme/app_theme.dart';

void main() {
  runApp(const TaskFlowApp());
}

class TaskFlowApp extends StatelessWidget {
  const TaskFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TaskFlow',

      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,

      home: const DashboardScreen(),
    );
  }
}
