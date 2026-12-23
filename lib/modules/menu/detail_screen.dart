import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/page_header.dart';

/// One shared page for menu items that do not have their own design yet.
class DetailScreen extends StatelessWidget {
  final String title;
  final IconData icon;
  const DetailScreen({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.pageTint,
    body: Column(
      children: [
        PageHeader(title: title),
        Expanded(
          child: EmptyState(icon: icon, title: title, message: 'This section is coming soon.'),
        ),
      ],
    ),
  );
}