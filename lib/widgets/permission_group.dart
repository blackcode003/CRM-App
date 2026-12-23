
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Icon + heading, then bullet lists. An empty subtitle hides the sub-heading.
class PermissionGroup extends StatelessWidget {
  final IconData icon;
  final String title;
  final Map<String, List<String>> sections;
  const PermissionGroup({super.key, required this.icon, required this.title, required this.sections});

  static const _text = TextStyle(fontSize: 12.5, height: 1.4, color: AppColors.subtitle);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Icon(icon, size: 20, color: AppColors.subtitle),
          const SizedBox(width: 8),
          Text(title,
              style: const TextStyle(
                  fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.chipSelected)),
        ]),
        for (final section in sections.entries)
          Padding(
            padding: const EdgeInsets.only(left: 30, top: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (section.key.isNotEmpty)
                  Text('- ${section.key}',
                      style: _text.copyWith(
                          fontWeight: FontWeight.w700, fontStyle: FontStyle.italic)),
                for (final item in section.value) Text('•  $item', style: _text),
              ],
            ),
          ),
      ],
    ),
  );
}