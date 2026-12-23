import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Title, description and a minus / value / plus control.
class NumberStepper extends StatelessWidget {
  final String title, description;
  final int value, min, max;
  final ValueChanged<int> onChanged;

  const NumberStepper({
    super.key,
    required this.title,
    required this.description,
    required this.value,
    required this.onChanged,
    this.min = 1,
    this.max = 120,
  });

  Widget _box(Widget child, {VoidCallback? onTap}) => Padding(
    padding: const EdgeInsets.only(right: 4),
    child: Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: AppColors.fieldBorder),
        borderRadius: BorderRadius.circular(6),
      ),
      child: InkWell(
        onTap: onTap,
        child: SizedBox(width: 58, height: 42, child: Center(child: child)),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(left: 8, bottom: 18),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 13.5, color: AppColors.heading)),
        const SizedBox(height: 4),
        Text(description, style: const TextStyle(fontSize: 11.5, color: AppColors.muted)),
        const SizedBox(height: 12),
        IntrinsicWidth(
          child: Column(
            children: [
              Row(children: [
                _box(const Icon(Icons.remove),
                    onTap: value > min ? () => onChanged(value - 1) : null),
                _box(Text('$value', style: const TextStyle(fontSize: 14))),
                _box(const Icon(Icons.add),
                    onTap: value < max ? () => onChanged(value + 1) : null),
              ]),
              const SizedBox(height: 6),
              const Text('Minutes', style: TextStyle(fontSize: 12, color: AppColors.muted)),
            ],
          ),
        ),
      ],
    ),
  );
}