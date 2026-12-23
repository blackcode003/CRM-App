import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../widgets/number_stepper.dart';
import '../../widgets/page_header.dart';
import '../../widgets/setting_toggle.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Static so choices stay while the app is running. Not saved to disk.
  static final Map<String, bool> _on = {
    'business': true,
    'actions': true,
    'limit': false,
    'notify': true,
    'bestTime': true,
    'logoutMobile': true,
    'logoutWeb': true,
    'calendar': false,
  };
  static int _notifyBefore = 15, _syncInterval = 5;
  static String _language = 'English (UK)';

  Widget _toggle(String key, String title, String description) => SettingToggle(
    title: title,
    description: description,
    value: _on[key]!,
    onChanged: (v) => setState(() => _on[key] = v),
  );

  Widget _section(String title, List<Widget> children, {bool open = false}) => ExpansionTile(
    initiallyExpanded: open,
    controlAffinity: ListTileControlAffinity.leading,
    shape: const Border(),
    collapsedShape: const Border(),
    childrenPadding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
    expandedCrossAxisAlignment: CrossAxisAlignment.start,
    title: Text(title,
        style: const TextStyle(
            fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.heading)),
    children: children,
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.white,
    body: Column(
      children: [
        const PageHeader(title: 'Settings'),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.only(bottom: 32),
            children: [_general(), _calendar(), _preferences()],
          ),
        ),
      ],
    ),
  );

  Widget _general() => _section('General', open: true, [
    _toggle('business', 'WhatsApp Business Messaging',
        'Send all WhatsApp messages through your WhatsApp Business account.'),
    _toggle('actions', 'Show Post-Interaction Actions',
        'Quick follow-up actions (email, SMS, WhatsApp) after every interaction submission.'),
    _toggle('limit', 'Limit Assign To option in CRM',
        'When enabled, only direct reportees, colleagues and manager are shown under '
            'Assign To. When disabled, all users in the current process are shown.'),
    _toggle('notify', 'WhatsApp Notifications',
        'I consent to receive important updates and support messages from '
            '${AppStrings.appName} via WhatsApp.'),
    _toggle('bestTime', 'Best Time to Call',
        "Show each lead's best time to call, based on when they usually answer, "
            'on leads, follow-ups and the CRM form.'),
    const SizedBox(height: 6),
    const Text('Manual Log out Settings',
        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.heading)),
    const SizedBox(height: 10),
    Container(
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 2),
      decoration: BoxDecoration(
          color: AppColors.pageTint, borderRadius: BorderRadius.circular(8)),
      child: Column(children: [
        _toggle('logoutMobile', 'Allow Log out on Mobile',
            'When enabled, users can manually logout from the app. Turn this off to '
                'prevent mobile logout for uninterrupted call tracking/recording.'),
        _toggle('logoutWeb', 'Allow Log out on Web',
            'When enabled, users can manually logout from the browser application.'),
      ]),
    ),
  ]);

  Widget _calendar() => _section('Calendar', [
    _toggle('calendar', 'Sync with local calendar',
        'Syncs your new events to your local calendar'),
    NumberStepper(
      title: 'Notify before (in mins)',
      description: 'Your local calendar will notify you based on this setting',
      value: _notifyBefore,
      onChanged: (v) => setState(() => _notifyBefore = v),
    ),
    NumberStepper(
      title: 'Sync interval (in mins)',
      description: 'Your calendar will sync every few minutes based on this setting',
      value: _syncInterval,
      onChanged: (v) => setState(() => _syncInterval = v),
    ),
  ]);

  Widget _preferences() => _section('Preferences', [
    Row(
      children: [
        const Expanded(
          child: Text('App Language',
              style: TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.subtitle)),
        ),
        DropdownButton<String>(
          value: _language,
          style: const TextStyle(fontSize: 13, color: AppColors.heading),
          items: [
            for (final l in const ['English (UK)', 'हिन्दी', 'मराठी'])
              DropdownMenuItem(value: l, child: Text(l)),
          ],
          onChanged: (v) => setState(() => _language = v!),
        ),
      ],
    ),
  ]);
}