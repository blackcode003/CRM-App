import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../modules/auth/login_screen.dart';
import '../modules/menu/detail_screen.dart';
import '../modules/profile/profile_screen.dart';
import '../services/session_service.dart';

/// Round avatar that opens the account menu.
class ProfileMenu extends StatelessWidget {
  const ProfileMenu({super.key});

  static const _checkOut = 'Check out';
  static const _items = [
    (label: 'My Profile', icon: Icons.account_circle_outlined),
    (label: 'Break Time', icon: Icons.free_breakfast_outlined),
    (label: 'Notifications', icon: Icons.notifications_none),
    (label: "What's New?", icon: Icons.campaign_outlined),
    (label: _checkOut, icon: Icons.logout),
  ];

  static Widget _avatar(double radius) => CircleAvatar(
    radius: radius,
    backgroundColor: AppColors.green,
    child: Text(AppStrings.userName[0],
        style: const TextStyle(
            color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
  );

  Future<void> _select(BuildContext context, String label) async {
    if (label == _checkOut) {
      await SessionService.logout();
      if (!context.mounted) return;
      Navigator.pushAndRemoveUntil(
          context, MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false);
      return;
    }
    final item = _items.firstWhere((i) => i.label == label);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => label == 'My Profile'
            ? const ProfileScreen()
            : DetailScreen(title: label, icon: item.icon),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => PopupMenuButton<String>(
    tooltip: 'Account',
    color: Colors.white,
    position: PopupMenuPosition.under,
    constraints: const BoxConstraints(minWidth: 240),
    onSelected: (label) => _select(context, label),
    itemBuilder: (_) => [
      PopupMenuItem(
        enabled: false,
        child: Row(children: [
          _avatar(24),
          const SizedBox(width: 12),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppStrings.userName,
                  style: TextStyle(fontSize: 16, color: AppColors.heading)),
              Text('Admin', style: TextStyle(color: AppColors.muted)),
            ],
          ),
        ]),
      ),
      for (final item in _items) ...[
        const PopupMenuDivider(height: 1),
        PopupMenuItem(
          value: item.label,
          child: Row(children: [
            Icon(item.icon, color: AppColors.muted),
            const SizedBox(width: 16),
            Text(item.label, style: const TextStyle(color: AppColors.subtitle)),
          ]),
        ),
      ],
    ],
    child: Badge(smallSize: 10, backgroundColor: Colors.redAccent, child: _avatar(20)),
  );
}