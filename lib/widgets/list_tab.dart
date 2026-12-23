
import 'package:crm/widgets/filter_chips.dart';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'empty_state.dart';
// import 'filter_chips.dart';
import 'tab_header.dart';

/// Header + date filter + empty state. Used by Customers and Allocations.
class ListTab extends StatefulWidget {
  final String title, badge, emptyTitle, emptyMessage;
  final IconData emptyIcon;
  final List<String> menuOptions;
  final ValueChanged<String>? onMenuSelected;
  final VoidCallback? onAdd; // non-null shows the + button

  const ListTab({
    super.key,
    required this.title,
    required this.badge,
    required this.emptyIcon,
    required this.emptyTitle,
    required this.emptyMessage,
    this.menuOptions = const [],
    this.onMenuSelected,
    this.onAdd,
  });

  @override
  State<ListTab> createState() => _ListTabState();
}

class _ListTabState extends State<ListTab> {
  static const _overall = 'Overall', _last30 = 'Last 30 Days', _range = 'Select Range';
  String _filter = _overall;
  DateTimeRange? _dates;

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
  Widget build(BuildContext context) => Column(
    children: [
      TabHeader(
        title: widget.title,
        badge: widget.badge,
        menuOptions: widget.menuOptions,
        onMenuSelected: widget.onMenuSelected,
        showActions: true,
      ),
      const SizedBox(height: 10),
      FilterChips(
          options: const [_overall, _last30, _range], selected: _filter, onSelected: _select),
      Expanded(
        child: Stack(
          children: [
            Positioned.fill(
              child: EmptyState(
                icon: widget.emptyIcon,
                title: widget.emptyTitle,
                message: widget.emptyMessage,
                showArrow: widget.onAdd != null,
              ),
            ),
            if (widget.onAdd != null)
              Positioned(
                right: 16,
                bottom: 40,
                child: FloatingActionButton(
                  heroTag: null,
                  tooltip: 'Add',
                  shape: const CircleBorder(),
                  backgroundColor: AppColors.brand,
                  foregroundColor: Colors.white,
                  onPressed: widget.onAdd,
                  child: const Icon(Icons.add, size: 30),
                ),
              ),
          ],
        ),
      ),
    ],
  );
}