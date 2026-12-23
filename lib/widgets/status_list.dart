import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../modules/interactions/interactions_screen.dart';
import 'section_title.dart';

/// "STATUSES" heading with a Unique / All filter and one row per status.
class StatusList extends StatefulWidget {
  const StatusList({super.key});
  @override
  State<StatusList> createState() => _StatusListState();
}

class _StatusListState extends State<StatusList> {
  String _mode = 'Unique';

  // Demo values until real data is connected.
  static const _statuses = [
    'Hot Followup',
    'Sales Closed',
    'Cold Followup',
    'Appointment Fixed',
    'Not contacted',
    'Not interested',
    'Others',
  ];

  @override
  Widget build(BuildContext context) => Column(
    children: [
      SectionTitle(
        'STATUSES',
        trailing: Container(
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin: const EdgeInsets.only(right: 40), // clear of the analytics tab
          decoration:
          BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(6)),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _mode,
              style: const TextStyle(fontSize: 13, color: AppColors.heading),
              items: [
                for (final m in const ['Unique', 'All'])
                  DropdownMenuItem(value: m, child: Text(m)),
              ],
              onChanged: (v) => setState(() => _mode = v!),
            ),
          ),
        ),
      ),
      Material(
        color: Colors.white,
        child: Column(
          children: [
            for (final (i, status) in _statuses.indexed) ...[
              if (i > 0) const Divider(height: 1),
              InkWell(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => InteractionsScreen(status: status, mode: _mode)),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(status,
                            style: const TextStyle(fontSize: 13.5, color: AppColors.subtitle)),
                      ),
                      const Text('0',
                          style: TextStyle(
                              fontWeight: FontWeight.w700, color: AppColors.subtitle)),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    ],
  );
}