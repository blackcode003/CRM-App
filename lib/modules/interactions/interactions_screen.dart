
import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../widgets/analytics_parts.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/filter_chips.dart';
import '../../widgets/gradient_header.dart';
import '../../widgets/tab_header.dart';

class InteractionsScreen extends StatefulWidget {
  final String? status; // the status row that was tapped
  final String mode; // Unique or All
  const InteractionsScreen({super.key, this.status, this.mode = 'Unique'});

  @override
  State<InteractionsScreen> createState() => _InteractionsScreenState();
}

class _InteractionsScreenState extends State<InteractionsScreen> {
  static const _range = 'Select Range';
  String _filter = 'Today';
  DateTimeRange? _dates;
  late String _mode = widget.mode;
  bool _cardView = true;

  Future<void> _select(String option) async {
    if (option == _range) {
      final picked = await showDateRangePicker(
        context: context,
        firstDate: DateTime(2020),
        lastDate: DateTime.now(),
        initialDateRange: _dates,
      );
      if (picked == null || !mounted) return;
      _dates = picked;
    }
    setState(() => _filter = option);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.pageTint,
    body: Column(
      children: [
        _header(),
        const SizedBox(height: 10),
        FilterChips(
            options: const ['Today', 'Last 30 Days', _range],
            selected: _filter,
            onSelected: _select),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: Align(
            alignment: Alignment.centerRight,
            child: SizedBox(
              width: 120,
              child: BoxDropdown(
                value: _mode,
                options: const ['Unique', 'All'],
                onChanged: (v) => setState(() => _mode = v),
              ),
            ),
          ),
        ),
        const Expanded(
          child: EmptyState(
            icon: Icons.note_alt_outlined,
            title: 'No interactions found',
            message: '',
          ),
        ),
      ],
    ),
  );

  Widget _header() => GradientHeader(
    child: SizedBox(
      height: 60,
      child: Row(
        children: [
          const BackButton(color: Colors.white),
          const Flexible(
            child: Text('Interactions',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: 6),
          const Badge(label: Text('0'), backgroundColor: Color(0x33000000)),
          const Spacer(),
          _action(Icons.search, 'Search', () => showDemo(context, 'Demo: search coming soon')),
          _action(
            Icons.filter_list,
            'Filter',
                () => showDemo(context, 'Status: ${widget.status ?? 'All'}'),
            dot: widget.status != null,
          ),
          _action(Icons.format_list_bulleted, 'List view',
                  () => setState(() => _cardView = false),
              selected: !_cardView),
          _action(Icons.featured_play_list_outlined, 'Card view',
                  () => setState(() => _cardView = true),
              selected: _cardView),
          const SizedBox(width: 4),
        ],
      ),
    ),
  );

  Widget _action(IconData icon, String tip, VoidCallback onTap,
      {bool dot = false, bool selected = false}) =>
      IconButton(
        tooltip: tip,
        visualDensity: VisualDensity.compact,
        color: Colors.white,
        style: IconButton.styleFrom(
          side: selected ? const BorderSide(color: Colors.white) : null,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
        icon: Badge(
          isLabelVisible: dot,
          smallSize: 8,
          backgroundColor: Colors.yellow,
          child: Icon(icon),
        ),
        onPressed: onTap,
      );
}