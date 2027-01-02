
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Text(
          'Categories',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),

        const SizedBox(height: 14),

        Row(
          children: [

            Expanded(
              child: _buildCategory(
                'Work',
                Icons.work_outline,
                AppColors.primary,
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: _buildCategory(
                'Personal',
                Icons.person_outline,
                AppColors.accent,
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: _buildCategory(
                'Study',
                Icons.school_outlined,
                AppColors.success,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCategory(
    String title,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 16,
        horizontal: 8,
      ),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        children: [

          Icon(
            icon,
            color: color,
            size: 28,
          ),

          const SizedBox(height: 8),

          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}
