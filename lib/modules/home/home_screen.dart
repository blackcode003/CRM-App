import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../services/call_service.dart';
import '../../widgets/asset_image_box.dart';
import '../../widgets/crm_form.dart';
import '../../widgets/customer_summary.dart';
import '../../widgets/filter_chips.dart';
import '../../widgets/gradient_header.dart';
import '../../widgets/home_bottom_bar.dart';
import '../../widgets/list_tab.dart';
import '../../widgets/menu_tab.dart';
import '../../widgets/open_actions.dart';
import '../../widgets/profile_menu.dart';
import '../../widgets/section_title.dart';
import '../../widgets/setup_checklist.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/status_list.dart';
import '../analytics/analytics_screen.dart';
import '../dialer/dialer_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _period = "Y'Day";
  CallDirection _direction = CallDirection.overall;
  int _tab = 0;
  String _allocation = 'New';

  String _time(int s) => '${s ~/ 60}m ${s % 60}s';

  void _message(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  Future<void> _addCustomer() async {
    final submitted = await CrmForm.open(context);
    if (submitted == true && mounted) _message('Demo: form submitted, not saved yet');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.pageTint,
    // IndexedStack keeps each tab's filter and scroll position.
    body: IndexedStack(
      index: _tab,
      children: [
        Column(children: [_header(), Expanded(child: _dashboard())]),
        ListTab(
          title: _allocation,
          badge: '0/0',
          menuOptions: const ['New', 'Pending', 'Completed'],
          onMenuSelected: (v) => setState(() => _allocation = v),
          emptyIcon: Icons.assignment_ind_outlined,
          emptyTitle: 'No ${_allocation.toLowerCase()} allocations found',
          emptyMessage: 'Admins can allocate new customers via bulk upload '
              'or data source integration from the admin web.',
        ),
        ListTab(
          title: 'Customers',
          badge: '0',
          emptyIcon: Icons.person_search_outlined,
          emptyTitle: 'No customers found',
          emptyMessage: "Click on '+' to create a customer",
          onAdd: _addCustomer,
        ),
        const MenuTab(),
      ],
    ),
    floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    floatingActionButton: _callButton(),
    bottomNavigationBar: HomeBottomBar(
      selected: _tab,
      onSelected: (i) => setState(() => _tab = i),
    ),
  );

  Widget _header() => GradientHeader(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      child: Row(
        children: [
          const AssetImageBox(AppStrings.logoWhite, width: 56, height: 28),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(AppStrings.company,
                    style: TextStyle(
                        color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Container(
                  width: 170,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white70),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(AppStrings.process,
                      style: TextStyle(
                          color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
          const ProfileMenu(),
        ],
      ),
    ),
  );

  Widget _dashboard() {
    final stats = CallService().statsFor(_period, _direction);
    return Stack(
      children: [
        ListView(
          padding: const EdgeInsets.only(bottom: 48),
          children: [
            _periodChips(),
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(8),
              child: Column(children: [
                _directionTabs(),
                const SizedBox(height: 16),
                Row(children: [
                  Expanded(
                    child: StatCard(label: 'Connected', count: stats.connected,
                        percent: stats.percent(stats.connected), color: AppColors.green),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: StatCard(label: 'Not Connected', count: stats.notConnected,
                        percent: stats.percent(stats.notConnected),
                        color: const Color(0xFFFFD9E0)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: StatCard(label: 'Personal', count: stats.personal,
                        percent: stats.percent(stats.personal),
                        color: const Color(0xFFD5EAFF)),
                  ),
                ]),
              ]),
            ),
            const SizedBox(height: 8),
            Material(
              color: Colors.white,
              child: InkWell(
                onTap: () => _message('Demo: call details coming soon'),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(children: [
                    Expanded(child: _talkTime(stats.average, 'Avg Talk Time')),
                    Expanded(child: _talkTime(stats.talkSeconds, 'Total Talk Time')),
                    const Icon(Icons.chevron_right, color: Color(0xFF007BE5)),
                  ]),
                ),
              ),
            ),
            const SizedBox(height: 4),
            const SetupChecklist(),
            const SectionTitle('CUSTOMERS'),
            CustomerSummary(
              stages: const [
                (label: 'Start', help: 'New customers not yet worked on', count: 0),
                (label: 'In Progress', help: 'Customers being followed up', count: 0),
                (label: 'Closed Won', help: 'Deals that were won', count: 0),
                (label: 'Closed Lost', help: 'Deals that were lost', count: 0),
              ],
              onOpen: () => setState(() => _tab = 2),
            ),
            const SectionTitle('OPEN ACTIONS'),
            OpenActions(
              actions: [
                (
                label: 'Allocations',
                count: 0,
                icon: Icons.assignment_turned_in_outlined,
                color: Colors.deepPurple,
                onTap: () => setState(() => _tab = 1),
                ),
                (
                label: 'Followups',
                count: 0,
                icon: Icons.event_available,
                color: AppColors.link,
                onTap: () => _message('Demo: follow-ups coming soon'),
                ),
                (
                label: 'Missed Calls',
                count: 0,
                icon: Icons.phone_missed,
                color: Colors.deepOrange,
                onTap: () => _message('Demo: missed calls coming soon'),
                ),
              ],
            ),
            const StatusList(),
          ],
        ),
        // Floating analytics tab on the right edge.
        Positioned(
          right: 0,
          top: 250,
          child: Material(
            color: AppColors.brand,
            borderRadius: const BorderRadius.horizontal(left: Radius.circular(24)),
            child: IconButton(
              tooltip: 'Analytics',
              color: Colors.white,
              icon: const Icon(Icons.bar_chart),
              onPressed: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const AnalyticsScreen())),
            ),
          ),
        ),
      ],
    );
  }

  Widget _periodChips() => FilterChips(
    options: CallService.periods,
    selected: _period,
    onSelected: (p) => setState(() => _period = p),
  );

  Widget _directionTabs() => Container(
    padding: const EdgeInsets.all(3),
    decoration:
    BoxDecoration(color: AppColors.pageTint, borderRadius: BorderRadius.circular(5)),
    child: Row(
      children: [
        for (final (direction, label) in const [
          (CallDirection.overall, 'Overall'),
          (CallDirection.outbound, 'Outbound'),
          (CallDirection.inbound, 'Inbound'),
        ])
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _direction = direction),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: direction == _direction ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '$label - ${CallService().statsFor(_period, direction).total}',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.subtitle,
                    fontWeight:
                    direction == _direction ? FontWeight.w700 : FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );

  Widget _talkTime(int seconds, String label) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(_time(seconds), style: const TextStyle(color: AppColors.subtitle)),
      const SizedBox(height: 4),
      Text(label, style: const TextStyle(color: AppColors.subtitle)),
    ],
  );

  Widget _callButton() => Container(
    width: 62,
    height: 62,
    decoration: const BoxDecoration(
      shape: BoxShape.circle,
      gradient: AppColors.headerGradient,
    ),
    child: IconButton(
      tooltip: 'Call',
      color: Colors.white,
      iconSize: 30,
      icon: const Icon(Icons.call),
      onPressed: () => Navigator.push(
          context, MaterialPageRoute(builder: (_) => const DialerScreen())),
    ),
  );
}