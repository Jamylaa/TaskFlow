
import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';
import 'package:taskflow/shared/widgets/category_section.dart';
import 'package:taskflow/shared/widgets/productivity_card.dart';
import 'package:taskflow/shared/widgets/statistics_card.dart';
import 'package:taskflow/shared/widgets/today_tasks_section.dart';
import 'package:taskflow/shared/widgets/welcome_section.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: AppColors.background,

      body: SafeArea(
        child: SingleChildScrollView(

          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Welcome section
              const WelcomeSection(),

              const SizedBox(height: 28),

              // Productivity card
              const ProductivityCard(),

              const SizedBox(height: 24),

              // Statistics title
              const Text(
                'Overview',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),

              const SizedBox(height: 14),

              // Statistics cards
              Row(
                children: [

                  Expanded(
                    child: StatisticsCard(
                      title: 'Total Tasks',
                      count: '24',
                      icon: Icons.task_alt,
                      color: AppColors.primary,
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: StatisticsCard(
                      title: 'Completed',
                      count: '18',
                      icon: Icons.check_circle_outline,
                      color: AppColors.success,
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: StatisticsCard(
                      title: 'Pending',
                      count: '6',
                      icon: Icons.pending_actions,
                      color: AppColors.secondary,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 26),

              // Categories
              const CategorySection(),

              const SizedBox(height: 26),

              // Today's tasks
              const TodayTasksSection(),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
