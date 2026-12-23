import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF0F5C63);
  static const primaryDark = Color(0xFF083B40);
  static const accent = Color(0xFFF2B134);
  static const background = Color(0xFFF3F6F6);
  static const surface = Colors.white;
  static const text = Color(0xFF172426);
  static const muted = Color(0xFF647578);
  static const success = Color(0xFF2E8B57);
  static const danger = Color(0xFFC0445A);
  static const info = Color(0xFF3B6FB6);

  // Onboarding and login
  static const brand = Color(0xFF0D47A1);
  static const brandLight = Color(0xFF42A5F5);
  static const brandFaded = Color(0xFFC5DCF7);
  static const heading = Color(0xFF252F45);
  static const subtitle = Color(0xFF596275);
  static const fieldBorder = Color(0xFFCFDEF0);
  static const link = Color(0xFF0A7BE0);
  static const chipSelected = Color(0xFF454F63);
  static const pageTint = Color(0xFFF1F6F9);
  static const green = Color(0xFF00B871);
  static const headerGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF0D47A1), Color(0xFF29B6F6)],
  );
  static const warning = Color(0xFFF5A300);
  static const brandGradient = LinearGradient(colors: [brand, brandLight]);
}