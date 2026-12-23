import 'package:flutter/material.dart';
import '../../widgets/analytics_card.dart';
import '../../widgets/page_header.dart';
import '../menu/detail_screen.dart';
import 'call_analytics_screen.dart';
import 'customer_analytics_screen.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  static const _items = [
    (
    title: 'Call Analytics',
    description:
    'Measure call volume, connection rates, and talk time over selected time periods.',
    icon: Icons.phone_in_talk_outlined,
    tint: Color(0xFFDCF0FF),
    ),
    (
    title: 'Customer Analytics',
    description:
    'Track customer distribution by stage and status with clear funnel management.',
    icon: Icons.pie_chart_outline,
    tint: Color(0xFFCFFAEF),
    ),
    (
    title: 'User Performances',
    description:
    'Identify top-performing agents by their call activity and customer engagement.',
    icon: Icons.reviews_outlined,
    tint: Color(0xFFFFF2DA),
    ),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.white,
    body: Column(
      children: [
        const PageHeader(title: 'Analytics'),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            itemCount: _items.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final item = _items[i];
              return AnalyticsCard(
                icon: item.icon,
                tint: item.tint,
                title: item.title,
                description: item.description,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => switch (item.title) {
                      'Call Analytics' => const CallAnalyticsScreen(),
                      'Customer Analytics' => const CustomerAnalyticsScreen(),
                      _ => DetailScreen(title: item.title, icon: item.icon),
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}