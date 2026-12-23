
import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../widgets/analytics_parts.dart';
import '../../widgets/filter_chips.dart';
import '../../widgets/page_header.dart';
import '../../widgets/tab_header.dart';
import 'call_analytics_screen.dart';

class CustomerAnalyticsScreen extends StatefulWidget {
  const CustomerAnalyticsScreen({super.key});
  @override
  State<CustomerAnalyticsScreen> createState() => _CustomerAnalyticsScreenState();
}

class _CustomerAnalyticsScreenState extends State<CustomerAnalyticsScreen> {
  String _period = 'Today';
  String? _field;

  static const _stages = ['Start', 'In Progress', 'Closed Won', 'Closed Lost'];

  void _setPeriod(String p) => setState(() => _period = p);

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.pageTint,
    floatingActionButton: FloatingActionButton(
      tooltip: 'Call Analytics',
      shape: const CircleBorder(),
      backgroundColor: AppColors.brand,
      foregroundColor: Colors.white,
      onPressed: () => Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const CallAnalyticsScreen())),
      child: const Icon(Icons.swap_horiz),
    ),
    body: Column(
      children: [
        const PageHeader(title: 'Customer Analytics'),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(8, 4, 8, 88),
            children: [
              FilterChips(options: analyticsPeriods, selected: _period, onSelected: _setPeriod),
              const DownloadHeader('CUSTOMER STAGES'),
              Align(
                alignment: Alignment.centerLeft,
                child: SizedBox(width: 180, child: _periodDropdown()),
              ),
              const SizedBox(height: 8),
              _stageCard(context),
              const SizedBox(height: 8),
              const DownloadHeader('CUSTOMERS BY'),
              Row(children: [
                Expanded(
                  child: BoxDropdown(
                    value: _field,
                    hint: 'Select Field',
                    options: const ['Source', 'Status', 'City', 'Priority'],
                    onChanged: (v) => setState(() => _field = v),
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(child: _periodDropdown()),
              ]),
              const SizedBox(height: 8),
              const ColoredBox(color: Colors.white, child: NoData(height: 240)),
              const Padding(
                padding: EdgeInsets.fromLTRB(6, 16, 6, 8),
                child: Text('CONVERSION FUNNEL',
                    style: TextStyle(fontSize: 13, color: AppColors.muted)),
              ),
              const ColoredBox(color: Colors.white, child: NoData(height: 200)),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _periodDropdown() =>
      BoxDropdown(value: _period, options: analyticsPeriods, onChanged: _setPeriod);

  Widget _stageCard(BuildContext context) => Material(
    color: Colors.white,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [for (final stage in _stages) Expanded(child: _stage(context, stage))]),
        const Divider(height: 1),
        const Padding(
          padding: EdgeInsets.all(12),
          child: Text('Tap stages to see status',
              style: TextStyle(fontSize: 13, color: AppColors.subtitle)),
        ),
      ],
    ),
  );

  Widget _stage(BuildContext context, String name) => InkWell(
    onTap: () => showDemo(context, '$name: no statuses yet'),
    child: Padding(
      padding: const EdgeInsets.all(6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(name,
                style: const TextStyle(
                    fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.subtitle)),
          ),
          const SizedBox(height: 10),
          const Text('0  0%', style: TextStyle(fontSize: 13, color: AppColors.subtitle)),
          const SizedBox(height: 8),
          Container(height: 100, color: const Color(0xFFF0F1F3)),
          const SizedBox(height: 8),
          const Text('0 Statuses', style: TextStyle(fontSize: 11, color: AppColors.muted)),
        ],
      ),
    ),
  );
}