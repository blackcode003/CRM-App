
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

typedef StageData = ({String label, String help, int count});

/// Total customers with a progress bar for each stage.
class CustomerSummary extends StatelessWidget {
  final List<StageData> stages;
  final VoidCallback onOpen;
  const CustomerSummary({super.key, required this.stages, required this.onOpen});

  static const _text = TextStyle(fontSize: 12, color: AppColors.subtitle);

  Widget _stage(StageData s, int total) {
    final share = total == 0 ? 0.0 : s.count / total;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          SizedBox(width: 72, child: Text(s.label, textAlign: TextAlign.right, style: _text)),
          const SizedBox(width: 6),
          Tooltip(
            message: s.help,
            triggerMode: TooltipTriggerMode.tap,
            child: const Icon(Icons.info_outline, size: 16, color: Colors.grey),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: LinearProgressIndicator(
              value: share,
              minHeight: 4,
              color: AppColors.link,
              backgroundColor: const Color(0xFFEFF1F3),
            ),
          ),
          SizedBox(
            width: 52,
            child: Text('${(share * 100).toStringAsFixed(1)}%',
                textAlign: TextAlign.right, style: _text),
          ),
          SizedBox(width: 28, child: Text('${s.count}', textAlign: TextAlign.right, style: _text)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = stages.fold<int>(0, (sum, s) => sum + s.count);
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 0),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 72,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.group_outlined, color: AppColors.subtitle),
                        const SizedBox(width: 6),
                        Text('$total',
                            style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: AppColors.subtitle)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text('Total\nCustomers', textAlign: TextAlign.center, style: _text),
                  ],
                ),
              ),
              Container(width: 1, height: 64, color: const Color(0xFFE3E7EB)),
              const SizedBox(width: 6),
              Expanded(child: Column(children: [for (final s in stages) _stage(s, total)])),
            ],
          ),
          const Divider(height: 20),
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              tooltip: 'View customers',
              color: AppColors.link,
              icon: const Icon(Icons.chevron_right),
              onPressed: onOpen,
            ),
          ),
        ],
      ),
    );
  }
}