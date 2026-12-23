
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Grey heading above a dashboard card, with an optional control on the right.
class SectionTitle extends StatelessWidget {
  final String title;
  final Widget? trailing;
  const SectionTitle(this.title, {super.key, this.trailing});

  @override
  Widget build(BuildContext context) => Container(
    constraints: const BoxConstraints(minHeight: 48),
    padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
    child: Row(
      children: [
        Expanded(
          child: Text(title, style: const TextStyle(fontSize: 13, color: AppColors.muted)),
        ),
        if (trailing != null) trailing!,
      ],
    ),
  );
}