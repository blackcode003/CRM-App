
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

typedef ActionData = ({
String label,
int count,
IconData icon,
Color color,
VoidCallback onTap,
});

/// Row of counts such as allocations, follow-ups and missed calls.
class OpenActions extends StatelessWidget {
  final List<ActionData> actions;
  const OpenActions({super.key, required this.actions});

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    child: Row(
      children: [
        for (final a in actions)
          Expanded(
            child: InkWell(
              onTap: a.onTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(a.icon, color: a.color, size: 28),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${a.count}',
                              style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.subtitle)),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(a.label,
                                style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    ),
  );
}