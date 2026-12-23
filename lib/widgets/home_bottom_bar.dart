
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Bottom bar with a notch for the round call button.
class HomeBottomBar extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onSelected;
  const HomeBottomBar({super.key, required this.selected, required this.onSelected});

  static const items = [
    (label: 'Home', icon: Icons.grid_view),
    (label: 'Allocations', icon: Icons.category),
    (label: 'Customers', icon: Icons.groups_outlined),
    (label: 'Menu', icon: Icons.menu),
  ];

  Widget _item(int i) {
    final color = i == selected ? AppColors.brand : AppColors.subtitle;
    return Expanded(
      child: InkWell(
        onTap: () => onSelected(i),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(items[i].icon, color: color),
            const SizedBox(height: 4),
            Text(items[i].label, style: TextStyle(fontSize: 11, color: color)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => BottomAppBar(
    color: Colors.white,
    elevation: 12,
    height: 68,
    padding: EdgeInsets.zero,
    shape: const CircularNotchedRectangle(),
    notchMargin: 6,
    child: Row(children: [_item(0), _item(1), const SizedBox(width: 76), _item(2), _item(3)]),
  );
}