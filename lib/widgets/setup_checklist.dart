import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class SetupChecklist extends StatelessWidget {
  const SetupChecklist({super.key});

  static const steps = [
    (title: 'Creating your customer', icon: Icons.how_to_reg, color: Color(0xFF1E88E5), done: true),
    (title: 'Making a call', icon: Icons.phone, color: AppColors.green, done: true),
    (title: 'Setup call recording path', icon: Icons.folder_open, color: Color(0xFF1E88E5), done: true),
    (title: 'View & Customize your CRM', icon: Icons.edit_document, color: AppColors.brand, done: false),
    (title: 'Adding your team', icon: Icons.group_add, color: Color(0xFF007BE5), done: false),
  ];

  @override
  Widget build(BuildContext context) {
    final progress = steps.where((s) => s.done).length / steps.length;
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Row(
              children: [
                const Text('👋', style: TextStyle(fontSize: 28)),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text("Let's Get Started",
                      style: TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.subtitle)),
                ),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox.square(
                      dimension: 40,
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 5,
                        color: AppColors.green,
                        backgroundColor: const Color(0xFFF4E9FA),
                      ),
                    ),
                    Text('${(progress * 100).round()}%', style: const TextStyle(fontSize: 11)),
                  ],
                ),
              ],
            ),
            const Divider(height: 28),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: AppColors.pageTint, borderRadius: BorderRadius.circular(6)),
              child: Column(
                children: [
                  for (final s in steps)
                    Card(
                      color: Colors.white,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      child: ListTile(
                        dense: true,
                        leading: Icon(s.icon, color: s.color),
                        title: Text(s.title,
                            style: const TextStyle(fontSize: 13.5, color: AppColors.subtitle)),
                        trailing: Icon(
                            s.done ? Icons.check_circle_outline : Icons.play_arrow,
                            color: s.done ? AppColors.green : AppColors.subtitle),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}