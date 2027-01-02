
import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/features/add_task/screens/add_task_screen.dart';
import 'package:taskflow/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:taskflow/features/settings/screens/settings_screen.dart';
import 'package:taskflow/features/statistics/screens/statistics_screen.dart';
import 'package:taskflow/features/tasks/screens/task_screen.dart';


class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {

  // Current selected page
  int _selectedIndex = 0;

  // All application screens
  final List<Widget> _screens = [
    const DashboardScreen(),
    const TasksScreen(),
    const AddTaskScreen(),
    const StatisticsScreen(),
    const SettingsScreen(),
  ];

  // Change selected page
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Display selected screen
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),

      // Bottom navigation
      bottomNavigationBar: NavigationBar(

        selectedIndex: _selectedIndex,

        onDestinationSelected: _onItemTapped,

        backgroundColor: Colors.white,

        indicatorColor: AppColors.primary.withValues(
          alpha: 0.12,
        ),

        elevation: 0,

        labelBehavior:
            NavigationDestinationLabelBehavior.alwaysShow,

        destinations: const [

          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),

          NavigationDestination(
            icon: Icon(Icons.checklist_outlined),
            selectedIcon: Icon(Icons.checklist_rounded),
            label: 'Tasks',
          ),

          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            selectedIcon: Icon(Icons.add_circle),
            label: 'Add',
          ),

          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart_rounded),
            label: 'Stats',
          ),

          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings_rounded),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
