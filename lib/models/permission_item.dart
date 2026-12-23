
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../constants/app_strings.dart';

class PermissionItem {
  final Permission permission;
  final IconData icon;
  final String title, reason;
  final bool androidOnly;
  const PermissionItem(this.permission, this.icon, this.title, this.reason,
      {this.androidOnly = false});

  static const all = [
    PermissionItem(Permission.calendarFullAccess, Icons.event, 'Calendar',
        'To sync your follow-up events to the calendar and show you timely notifications'),
    PermissionItem(Permission.locationWhenInUse, Icons.location_on, 'Location',
        'To tag your location with each interaction you add. You can turn location off at any time'),
    PermissionItem(Permission.notification, Icons.notifications_active, 'Notifications',
        'To show real-time app notifications'),
    PermissionItem(Permission.camera, Icons.photo_camera_outlined, 'Camera',
        'To take photos and attach them to interactions as proof of visit or customer documents'),
    PermissionItem(Permission.ignoreBatteryOptimizations, Icons.battery_charging_full, 'Battery',
        'To let ${AppStrings.appName} run in the background and help with call tracking during calls',
        androidOnly: true),
    PermissionItem(Permission.phone, Icons.phone, 'Phone',
        'To track and update your call logs. Only calls from the logged-in phone number are tracked',
        androidOnly: true),
    PermissionItem(Permission.systemAlertWindow, Icons.account_box, 'Overlay',
        'To show caller ID for calls from your customers',
        androidOnly: true),
  ];
}