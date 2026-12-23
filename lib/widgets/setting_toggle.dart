import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Switch on the left, title and description on the right.
class SettingToggle extends StatelessWidget {
  final String title, description;
  final bool value;
  final ValueChanged<bool> onChanged;

  const SettingToggle({
    super.key,
    required this.title,
    required this.description,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Switch(value: value, onChanged: onChanged),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.subtitle)),
              const SizedBox(height: 4),
              Text(description,
                  style: const TextStyle(fontSize: 11.5, height: 1.4, color: AppColors.muted)),
            ],
          ),
        ),
      ],
    ),
  );
}