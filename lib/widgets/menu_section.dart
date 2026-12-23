import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

typedef MenuItemData = ({String label, IconData icon, Color color});

/// White expandable section. Pass a MenuGrid or a list of MenuRows.
class MenuSection extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final bool initiallyExpanded;

  const MenuSection({
    super.key,
    required this.title,
    required this.children,
    this.initiallyExpanded = false,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: ExpansionTile(
      initiallyExpanded: initiallyExpanded,
      controlAffinity: ListTileControlAffinity.leading,
      backgroundColor: Colors.white,
      collapsedBackgroundColor: Colors.white,
      shape: const Border(),
      collapsedShape: const Border(),
      title: Text(title, style: const TextStyle(fontSize: 16, color: AppColors.subtitle)),
      children: children,
    ),
  );
}

/// Two-column grid of cards.
class MenuGrid extends StatelessWidget {
  final List<MenuItemData> items;
  final ValueChanged<MenuItemData> onTap;
  const MenuGrid({super.key, required this.items, required this.onTap});

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: AppColors.pageTint,
    child: GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(14),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.7,
      children: [
        for (final item in items) MenuTile(item: item, onTap: () => onTap(item)),
      ],
    ),
  );
}

class MenuTile extends StatelessWidget {
  final MenuItemData item;
  final VoidCallback onTap;
  const MenuTile({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) => Card(
    color: Colors.white,
    margin: EdgeInsets.zero,
    elevation: 3,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
    child: InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(item.icon, color: item.color, size: 30),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(item.label,
                style: const TextStyle(fontSize: 13.5, color: AppColors.chipSelected)),
          ),
        ],
      ),
    ),
  );
}

/// Icon + label row with optional subtitle and trailing widget.
class MenuRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback onTap;

  const MenuRow({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) => ListTile(
    leading: Icon(icon, color: const Color(0xFFF57C00)),
    title: Text(label, style: const TextStyle(fontSize: 15, color: AppColors.subtitle)),
    subtitle: subtitle == null
        ? null
        : Text(subtitle!, style: const TextStyle(fontSize: 12.5, color: AppColors.muted)),
    trailing: trailing,
    onTap: onTap,
  );
}