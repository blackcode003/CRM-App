import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../modules/analytics/analytics_screen.dart';
import '../modules/auth/login_screen.dart';
import '../modules/interactions/interactions_screen.dart';
import '../modules/menu/detail_screen.dart';
import '../modules/settings/settings_screen.dart';
import '../services/session_service.dart';
import 'delete_account_sheet.dart';
import 'menu_section.dart';
import 'tab_header.dart';

class MenuTab extends StatelessWidget {
  const MenuTab({super.key});

  static const _blue = Color(0xFF007BE5);
  static const _orange = Color(0xFFF5A300);
  static const _red = Color(0xFFFF4B1F);
  static const _green = Color(0xFF00B871);

  static const _recordingPath = '/storage/emulated/0/Record/Call';

  static const List<MenuItemData> _admin = [
    (label: 'Users', icon: Icons.person_outline, color: _blue),
    (label: 'Teams', icon: Icons.groups_outlined, color: _green),
  ];

  static const List<MenuItemData> _user = [
    (label: 'Follow-Ups', icon: Icons.event_available, color: _red),
    (label: 'Calendar', icon: Icons.calendar_today_outlined, color: _blue),
    (label: 'Call Logs', icon: Icons.phone_in_talk_outlined, color: _blue),
    (label: 'Request Reports', icon: Icons.description_outlined, color: _orange),
    (label: 'Gmail Inbox', icon: Icons.mail_outline, color: _red),
    (label: 'Recurring Follow-Ups', icon: Icons.event_repeat, color: _orange),
    (label: 'Rechurn Customers', icon: Icons.restart_alt, color: _red),
    (label: 'Interactions', icon: Icons.note_add_outlined, color: _green),
    (label: 'Analytics', icon: Icons.bar_chart, color: _red),
  ];

  static const List<MenuItemData> _configuration = [
    (label: 'Calling', icon: Icons.dialpad, color: _blue),
    (label: 'Notifications', icon: Icons.notifications_active_outlined, color: _red),
    (label: 'Data Management', icon: Icons.storage, color: _orange),
    (label: 'Automations', icon: Icons.account_tree_outlined, color: _orange),
    (label: 'CRM Fields', icon: Icons.edit_note, color: _orange),
  ];

  void _open(BuildContext context, String title, IconData icon) => Navigator.push(
      context, MaterialPageRoute(builder: (_) => DetailScreen(title: title, icon: icon)));

  void _help(BuildContext context) => showDialog<void>(
    context: context,
    builder: (dialog) => AlertDialog(
      title: const Text('Call recordings path'),
      content: const Text(
          'This is the folder where your phone saves call recordings. '
              'It can differ between phone brands.'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(dialog), child: const Text('OK')),
      ],
    ),
  );

  Future<void> _deleteAccount(BuildContext context) async {
    final ok = await DeleteAccountSheet.show(context);
    if (ok && context.mounted) showDemo(context, 'Demo: no account was deleted');
  }

  Future<void> _logout(BuildContext context) async {
    final ok = await _confirm(context, 'Logout?', 'You will need to sign in again.', 'Logout');
    if (ok) await SessionService.logout();
    if (ok && context.mounted) {
      Navigator.pushAndRemoveUntil(
          context, MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false);
    }
  }

  Future<bool> _confirm(
      BuildContext context, String title, String message, String action) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(dialog, true), child: Text(action)),
        ],
      ),
    );
    return result ?? false;
  }

  MenuRow _page(BuildContext context, String label, IconData icon) =>
      MenuRow(icon: icon, label: label, onTap: () => _open(context, label, icon));

  @override
  Widget build(BuildContext context) {
    MenuGrid grid(List<MenuItemData> items) =>
        MenuGrid(
          items: items,
          onTap: (i) => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => switch (i.label) {
                'Analytics' => const AnalyticsScreen(),
                'Interactions' => const InteractionsScreen(),
                _ => DetailScreen(title: i.label, icon: i.icon),
              },
            ),
          ),
        );

    return Column(
      children: [
        const TabHeader(title: 'Menu'),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.only(bottom: 48),
            children: [
              MenuSection(title: 'ADMINISTRATION', children: [grid(_admin)]),
              MenuSection(title: 'USER', children: [grid(_user)]),
              MenuSection(
                title: 'CONFIGURATION',
                initiallyExpanded: true,
                children: [grid(_configuration)],
              ),
              MenuSection(
                title: 'CALL TRACKING SETTINGS',
                initiallyExpanded: true,
                children: [
                  MenuRow(
                    icon: Icons.folder_open,
                    label: 'Call Recordings Path',
                    subtitle: _recordingPath,
                    trailing: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.brand,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                      ),
                      onPressed: () => _help(context),
                      child: const Text('Help?'),
                    ),
                    onTap: () => _open(context, 'Call Recordings Path', Icons.folder_open),
                  ),
                  _page(context, 'Call Track Assist', Icons.phone_in_talk_outlined),
                ],
              ),
              MenuSection(
                title: 'OTHERS',
                initiallyExpanded: true,
                children: [
                  _page(context, 'Templates', Icons.description_outlined),
                  MenuRow(
                    icon: Icons.settings_outlined,
                    label: 'Settings',
                    onTap: () => Navigator.push(
                        context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
                  ),
                  _page(context, 'Contact Support', Icons.support_agent),
                  _page(context, 'Privacy Policy', Icons.privacy_tip_outlined),
                  MenuRow(
                    icon: Icons.no_accounts_outlined,
                    label: 'Delete Account',
                    onTap: () => _deleteAccount(context),
                  ),
                  MenuRow(
                    icon: Icons.logout,
                    label: 'Logout',
                    onTap: () => _logout(context),
                  ),
                ],
              ),
              const Text('Version ${AppStrings.version}',
                  textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted)),
            ],
          ),
        ),
      ],
    );
  }
}