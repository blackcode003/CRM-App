
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Tinted icon box with a title and short description.
class AnalyticsCard extends StatelessWidget {
  final IconData icon;
  final Color tint;
  final String title, description;
  final VoidCallback onTap;

  const AnalyticsCard({
    super.key,
    required this.icon,
    required this.tint,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 72,
            decoration: BoxDecoration(color: tint, borderRadius: BorderRadius.circular(4)),
            child: Icon(icon, size: 34, color: AppColors.subtitle),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.subtitle)),
                const SizedBox(height: 4),
                Text(description,
                    style: const TextStyle(fontSize: 12, height: 1.4, color: AppColors.muted)),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}