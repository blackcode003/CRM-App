
import 'package:flutter/material.dart';
import 'gradient_header.dart';

void showDemo(BuildContext context, String text) =>
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

/// Gradient top bar with a title, optional count badge, dropdown and actions.
class TabHeader extends StatelessWidget {
  final String title;
  final String? badge;
  final List<String> menuOptions; // non-empty shows a dropdown on the title
  final ValueChanged<String>? onMenuSelected;
  final bool showActions;

  const TabHeader({
    super.key,
    required this.title,
    this.badge,
    this.menuOptions = const [],
    this.onMenuSelected,
    this.showActions = false,
  });

  static const _actions = [
    (icon: Icons.search, label: 'Search'),
    (icon: Icons.filter_list, label: 'Filter'),
    (icon: Icons.phone_callback, label: 'Sync calls'),
    (icon: Icons.more_vert, label: 'More'),
  ];

  Widget _title() => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(title,
          style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w700)),
      if (badge != null)
        Container(
          margin: const EdgeInsets.only(left: 8),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
              color: const Color(0x33000000), borderRadius: BorderRadius.circular(4)),
          child: Text(badge!, style: const TextStyle(color: Colors.white, fontSize: 13)),
        ),
      if (menuOptions.isNotEmpty) const Icon(Icons.arrow_drop_down, color: Colors.white),
    ],
  );

  @override
  Widget build(BuildContext context) => GradientHeader(
    child: SizedBox(
      height: 60,
      child: Padding(
        padding: const EdgeInsets.only(left: 18, right: 4),
        child: Row(
          children: [
            if (menuOptions.isEmpty)
              _title()
            else
              PopupMenuButton<String>(
                onSelected: onMenuSelected,
                itemBuilder: (_) => [
                  for (final o in menuOptions) PopupMenuItem(value: o, child: Text(o)),
                ],
                child: _title(),
              ),
            const Spacer(),
            if (showActions)
              for (final a in _actions)
                IconButton(
                  tooltip: a.label,
                  color: Colors.white,
                  icon: Icon(a.icon),
                  onPressed: () => showDemo(context, 'Demo: ${a.label} coming soon'),
                ),
          ],
        ),
      ),
    ),
  );
}