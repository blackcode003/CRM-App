
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// White expandable card used to group form fields.
class FormSection extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const FormSection({super.key, required this.title, required this.children});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: ExpansionTile(
      initiallyExpanded: true,
      maintainState: true, // keeps validation working when collapsed
      controlAffinity: ListTileControlAffinity.leading,
      backgroundColor: Colors.white,
      collapsedBackgroundColor: Colors.white,
      shape: const Border(),
      collapsedShape: const Border(),
      childrenPadding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
      title: Text(title, style: const TextStyle(fontSize: 17, color: AppColors.subtitle)),
      children: children,
    ),
  );
}