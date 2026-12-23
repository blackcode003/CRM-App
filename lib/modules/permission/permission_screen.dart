import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../constants/app_colors.dart';
import '../../models/permission_item.dart';
import '../../widgets/app_button.dart';
import '../../widgets/gradient_header.dart';
import '../home/home_screen.dart';

class PermissionScreen extends StatefulWidget {
  const PermissionScreen({super.key});
  @override
  State<PermissionScreen> createState() => _PermissionScreenState();
}

class _PermissionScreenState extends State<PermissionScreen> with WidgetsBindingObserver {
  final List<PermissionItem> _items = [
    for (final item in PermissionItem.all)
      if (!item.androidOnly || defaultTargetPlatform == TargetPlatform.android) item,
  ];
  final Set<Permission> _granted = {};
  bool _requesting = false;

  bool get _allGranted => _granted.length == _items.length;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refresh();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // Re-check after the user comes back from the system settings.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refresh();
  }

  Future<void> _refresh() async {
    final granted = <Permission>{};
    for (final item in _items) {
      if (await item.permission.isGranted) granted.add(item.permission);
    }
    if (!mounted) return;
    setState(() {
      _granted
        ..clear()
        ..addAll(granted);
    });
  }

  Future<void> _request() async {
    if (_requesting) return;
    if (_allGranted) return _openHome();
    setState(() => _requesting = true);
    var blocked = false;
    // One at a time, so the system dialogs don't collide.
    for (final item in _items) {
      if (await item.permission.isGranted) continue;
      final status = await item.permission.request();
      if (status.isPermanentlyDenied) blocked = true;
      await _refresh();
      if (!mounted) return;
    }
    setState(() => _requesting = false);
    if (_allGranted) {
      _openHome();
    } else if (blocked) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Some permissions are blocked'),
        action: SnackBarAction(label: 'Settings', onPressed: openAppSettings),
      ));
    }
  }

  void _openHome() => Navigator.pushReplacement(
      context, MaterialPageRoute(builder: (_) => const HomeScreen()));

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.white,
    body: Column(
      children: [
        GradientHeader(
          child: SizedBox(
            height: 62,
            child: Row(
              children: [
                const SizedBox(width: 72), // same width as Skip, keeps title centered
                const Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text('App Permissions',
                        style: TextStyle(
                            color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
                  ),
                ),
                SizedBox(
                  width: 72,
                  child: TextButton(
                    onPressed: _openHome,
                    child: const Text('Skip',
                        style: TextStyle(color: Colors.white, fontSize: 15)),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 24, 24, 12),
            children: [for (final item in _items) _row(item)],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(54, 4, 54, 20),
            child: AppButton(
              label: _allGranted ? 'Continue' : 'Request Permissions',
              showArrow: false,
              loading: _requesting,
              onPressed: _request,
            ),
          ),
        ),
      ],
    ),
  );

  Widget _row(PermissionItem item) {
    final ok = _granted.contains(item.permission);
    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: const Color(0xFFE3F0FD),
            child: Icon(item.icon, color: AppColors.brand, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(item.title,
                        style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.subtitle)),
                    const SizedBox(width: 6),
                    Icon(ok ? Icons.check_circle_outline : Icons.error_outline,
                        size: 15, color: ok ? AppColors.green : AppColors.warning),
                  ],
                ),
                const SizedBox(height: 6),
                Text(item.reason,
                    style: const TextStyle(
                        fontSize: 12.5, height: 1.4, color: Color(0xFF777777))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}