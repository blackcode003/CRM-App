
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'tab_header.dart';

/// Date filters shown on the analytics pages (labels match the design).
const analyticsPeriods = ['Today', 'Yesterday', 'Last 7 Days', 'Last 30 Days'];

/// Grey section heading with a small download button beside it.
class DownloadHeader extends StatelessWidget {
  final String title;
  const DownloadHeader(this.title, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(6, 6, 6, 2),
    child: Row(
      children: [
        Text(title, style: const TextStyle(fontSize: 13, color: AppColors.muted)),
        const SizedBox(width: 6),
        IconButton(
          tooltip: 'Download',
          color: AppColors.link,
          iconSize: 20,
          icon: const Icon(Icons.file_download_outlined),
          onPressed: () => showDemo(context, 'Demo: download coming soon'),
        ),
      ],
    ),
  );
}

/// White bordered dropdown.
class BoxDropdown extends StatelessWidget {
  final String? value;
  final String hint;
  final List<String> options;
  final ValueChanged<String> onChanged;

  const BoxDropdown({
    super.key,
    required this.value,
    required this.options,
    required this.onChanged,
    this.hint = 'Select',
  });

  @override
  Widget build(BuildContext context) => Container(
    height: 40,
    padding: const EdgeInsets.symmetric(horizontal: 10),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: const Color(0xFFDCE3EA)),
      borderRadius: BorderRadius.circular(6),
    ),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: value,
        isExpanded: true,
        hint: Text(hint, style: const TextStyle(fontSize: 13)),
        style: const TextStyle(fontSize: 13, color: AppColors.heading),
        items: [for (final o in options) DropdownMenuItem(value: o, child: Text(o))],
        onChanged: (v) => onChanged(v!),
      ),
    ),
  );
}

class NoData extends StatelessWidget {
  final double height;
  const NoData({super.key, this.height = 150});

  @override
  Widget build(BuildContext context) => SizedBox(
    height: height,
    child: const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.insert_chart_outlined, size: 64, color: Color(0xFFD5DAE0)),
          SizedBox(height: 8),
          Text('No data to display', style: TextStyle(fontSize: 13, color: Colors.grey)),
        ],
      ),
    ),
  );
}

/// Simple vertical bars. Shows NoData when every value is zero.
class MiniBarChart extends StatelessWidget {
  final Map<String, int> values;
  final String Function(int)? format;
  const MiniBarChart({super.key, required this.values, this.format});

  @override
  Widget build(BuildContext context) {
    final top = values.values.fold<int>(0, (a, b) => b > a ? b : a);
    if (top == 0) return const NoData();
    return SizedBox(
      height: 150,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final e in values.entries)
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(format?.call(e.value) ?? '${e.value}',
                      style: const TextStyle(fontSize: 12, color: AppColors.subtitle)),
                  const SizedBox(height: 4),
                  Container(width: 36, height: 90 * e.value / top, color: AppColors.brandLight),
                  const SizedBox(height: 4),
                  Text(e.key, style: const TextStyle(fontSize: 11, color: AppColors.muted)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}