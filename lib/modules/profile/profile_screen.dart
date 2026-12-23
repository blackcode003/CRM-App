
import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../widgets/page_header.dart';
import '../../widgets/permission_group.dart';
import '../../widgets/tab_header.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // Demo details. Replace with the signed-in user's data.
  static const _phone = '+919325723165';
  static const _email = 'pranavnanne@gmail.com';
  static const _created = '16 Dec 2026';

  static const _heading = TextStyle(fontSize: 15, color: AppColors.subtitle);
  static const _text = TextStyle(fontSize: 13, color: AppColors.subtitle);

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.pageTint,
    body: Column(
      children: [
        const PageHeader(title: 'My Profile'),
        // The profile card stays fixed while the rest scrolls.
        _card(_profile(context)),
        Expanded(
          child: SafeArea(
            top: false,
            child: ListView(
              padding: const EdgeInsets.only(top: 12),
              children: [_card(_account(context)), const SizedBox(height: 12), _card(_permissions())],
            ),
          ),
        ),
      ],
    ),
  );

  Widget _card(Widget child) => Card(
    color: Colors.white,
    margin: const EdgeInsets.symmetric(horizontal: 4),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: SizedBox(width: double.infinity, child: child),
    ),
  );

  Widget _profile(BuildContext context) => Column(
    children: [
      Row(
        children: [
          Stack(
            children: [
              Container(
                width: 90,
                height: 90,
                margin: const EdgeInsets.only(right: 8, bottom: 8),
                decoration: BoxDecoration(
                    color: AppColors.pageTint, borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.person, size: 48, color: Colors.grey),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: IconButton.outlined(
                  tooltip: 'Change photo',
                  style: IconButton.styleFrom(backgroundColor: Colors.white),
                  iconSize: 16,
                  icon: const Icon(Icons.photo_camera_outlined),
                  onPressed: () => showDemo(context, 'Demo: photo upload coming soon'),
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Hello,', style: _text),
                const SizedBox(height: 4),
                const Text('${AppStrings.userName} !',
                    style: TextStyle(fontSize: 18, color: AppColors.heading)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                      color: Colors.pink.shade50, borderRadius: BorderRadius.circular(20)),
                  child: Text('● Admin',
                      style: TextStyle(fontSize: 12, color: Colors.pink.shade700)),
                ),
              ],
            ),
          ),
        ],
      ),
      const SizedBox(height: 8),
      _row(Icons.phone_outlined, AppColors.green, _phone,
          trailing: const Icon(Icons.verified, size: 18, color: AppColors.link)),
      const Divider(height: 1),
      _row(Icons.mark_email_unread_outlined, Colors.orange, _email,
          trailing: TextButton(
            style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
            onPressed: () => showDemo(context, 'Demo: no email sent'),
            child: const Text('Verify Email', style: TextStyle(fontSize: 12.5)),
          )),
      const Divider(height: 1),
      _row(Icons.badge_outlined, AppColors.link, 'Admin'),
    ],
  );

  Widget _row(IconData icon, Color color, String text, {Widget? trailing}) => SizedBox(
    height: 42,
    child: Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 14),
        Flexible(child: Text(text, overflow: TextOverflow.ellipsis, style: _text)),
        if (trailing != null) ...[const SizedBox(width: 8), trailing],
      ],
    ),
  );

  Widget _account(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text('Account Information', style: _heading),
      _row(Icons.account_circle_outlined, Colors.orange, 'Account Created on $_created'),
      OutlinedButton(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.brand,
          side: const BorderSide(color: AppColors.brand),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
        onPressed: () => showDemo(context, 'Demo: password change coming soon'),
        child: const Text('Change Password', style: TextStyle(fontSize: 13)),
      ),
    ],
  );

  Widget _permissions() => const Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('Allowed Permissions', style: _heading),
      PermissionGroup(icon: Icons.web_asset, title: 'Access to Modules', sections: {
        '': ['User Web Panel'],
      }),
      PermissionGroup(icon: Icons.storage, title: 'Data Management', sections: {
        'Bulk Actions': ['Bulk Import', 'Bulk Export', 'Bulk Delete'],
        'Integrations': ['Manage Integrations'],
      }),
      PermissionGroup(icon: Icons.call_outlined, title: 'Call Management', sections: {
        'Call Tracking': ['Track Personal Calls', 'Call Tracking Mandatory'],
        'Call Recording': ['Play Call Recordings', 'Download Call Recordings'],
        'Interaction Popup': ['Show Pop-up'],
      }),
      PermissionGroup(icon: Icons.groups_outlined, title: 'Customers', sections: {
        '': [
          'View all Customers',
          'Edit all Customers',
          'Delete all Customers',
          'Assign Customers',
          'Rechurn Customers',
        ],
      }),
      PermissionGroup(icon: Icons.file_download_outlined, title: 'Download Reports', sections: {
        'You have access to download all reports': [],
      }),
    ],
  );
}