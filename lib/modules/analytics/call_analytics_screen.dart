
import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../services/call_service.dart';
import '../../widgets/analytics_parts.dart';
import '../../widgets/filter_chips.dart';
import '../../widgets/page_header.dart';
import 'customer_analytics_screen.dart';

class CallAnalyticsScreen extends StatefulWidget {
  const CallAnalyticsScreen({super.key});
  @override
  State<CallAnalyticsScreen> createState() => _CallAnalyticsScreenState();
}

class _CallAnalyticsScreenState extends State<CallAnalyticsScreen> {
  String _period = 'Today', _user = 'All';
  CallDirection _direction = CallDirection.overall;

  static String _time(int s) => '${s ~/ 60}m ${s % 60}s';

  void _setPeriod(String p) => setState(() => _period = p);

  // CallService calls yesterday "Y'Day".
  String get _key => _period == 'Yesterday' ? "Y'Day" : _period;

  @override
  Widget build(BuildContext context) {
    final service = CallService();
    final stats = service.statsFor(_key, _direction);
    return Scaffold(
      backgroundColor: AppColors.pageTint,
      floatingActionButton: FloatingActionButton(
        tooltip: 'Customer Analytics',
        shape: const CircleBorder(),
        backgroundColor: AppColors.brand,
        foregroundColor: Colors.white,
        onPressed: () => Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (_) => const CustomerAnalyticsScreen())),
        child: const Icon(Icons.swap_horiz),
      ),
      body: Column(
        children: [
          const PageHeader(title: 'Call Analytics'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(8, 4, 8, 88),
              children: [
                FilterChips(options: analyticsPeriods, selected: _period, onSelected: _setPeriod),
                const DownloadHeader('CALL TRENDS'),
                Row(children: [
                  Expanded(
                    flex: 2,
                    child: BoxDropdown(
                      value: _user,
                      options: const ['All', AppStrings.userName],
                      onChanged: (v) => setState(() => _user = v),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 3,
                    child: BoxDropdown(
                        value: _period, options: analyticsPeriods, onChanged: _setPeriod),
                  ),
                ]),
                const SizedBox(height: 8),
                _tabs(),
                const SizedBox(height: 10),
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _total('Total Calls', '${stats.total}'),
                      MiniBarChart(values: stats.total == 0 ? const {} : {
                        'Connected': stats.connected,
                        'Not Connected': stats.notConnected,
                        'Personal': stats.personal,
                      }),
                      const Divider(height: 24),
                      _total('Total Talk Time', _time(stats.talkSeconds)),
                      MiniBarChart(
                        format: _time,
                        values: {
                          if (_direction != CallDirection.inbound)
                            'Outbound':
                            service.statsFor(_key, CallDirection.outbound).talkSeconds,
                          if (_direction != CallDirection.outbound)
                            'Inbound':
                            service.statsFor(_key, CallDirection.inbound).talkSeconds,
                        },
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.fromLTRB(6, 16, 6, 8),
                  child: Text('LOGIN ANALYTICS',
                      style: TextStyle(fontSize: 13, color: AppColors.muted)),
                ),
                _login(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabs() => SegmentedButton<CallDirection>(
    showSelectedIcon: false,
    segments: const [
      ButtonSegment(value: CallDirection.overall, label: Text('Overall')),
      ButtonSegment(value: CallDirection.outbound, label: Text('Outbound')),
      ButtonSegment(value: CallDirection.inbound, label: Text('Inbound')),
    ],
    selected: {_direction},
    onSelectionChanged: (s) => setState(() => _direction = s.first),
  );

  Widget _total(String label, String value) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(fontSize: 13, color: AppColors.subtitle)),
      Text(value, style: const TextStyle(fontSize: 18, color: AppColors.subtitle)),
    ],
  );

  // Demo values: login time is not tracked yet.
  Widget _login() => Container(
    color: Colors.white,
    padding: const EdgeInsets.all(10),
    child: Row(
      children: [
        const Expanded(
          flex: 2,
          child: Text('Login Duration\n0m 0s',
              style: TextStyle(fontSize: 12.5, color: AppColors.subtitle)),
        ),
        Expanded(
          flex: 5,
          child: LayoutBuilder(
            builder: (context, box) => Wrap(
              runSpacing: 14,
              children: [
                for (final (label, icon, color) in const [
                  ('Wrap up Time', Icons.task_alt, Colors.indigo),
                  ('Break Time', Icons.free_breakfast_outlined, Colors.blue),
                  ('Idle Time', Icons.hourglass_empty, Colors.deepOrange),
                  ('Total Talk Time', Icons.timer_outlined, Colors.green),
                ])
                  SizedBox(
                    width: box.maxWidth / 2,
                    child: Row(children: [
                      Icon(icon, color: color, size: 22),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text('$label\n0m 0s',
                            style: const TextStyle(fontSize: 11.5, color: AppColors.subtitle)),
                      ),
                    ]),
                  ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}