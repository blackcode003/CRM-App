
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Row of selectable chips. The selected one is filled dark.
class FilterChips extends StatelessWidget {
  final List<String> options;
  final String selected;
  final ValueChanged<String> onSelected;
  const FilterChips({super.key, required this.options, required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.all(8),
    child: Row(
      children: [
        for (final option in options)
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                backgroundColor: option == selected ? AppColors.chipSelected : Colors.white,
                foregroundColor: option == selected ? Colors.white : AppColors.chipSelected,
                side: const BorderSide(color: Color(0xFFDCE3EA)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
              ),
              onPressed: () => onSelected(option),
              child: Text(option),
            ),
          ),
      ],
    ),
  );
}