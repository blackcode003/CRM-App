
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_colors.dart';

/// Pink-orange top bar with soft circles, drawn behind the status bar.
class GradientHeader extends StatelessWidget {
  final Widget child;
  const GradientHeader({super.key, required this.child});

  static Widget _circle(double size) => Container(
    width: size,
    height: size,
    decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0x1FFFFFFF)),
  );

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.light,
    child: Container(
      width: double.infinity,
      clipBehavior: Clip.hardEdge,
      decoration: const BoxDecoration(gradient: AppColors.headerGradient),
      child: Stack(
        children: [
          Positioned(top: -70, left: -50, child: _circle(150)),
          Positioned(top: -50, right: -30, child: _circle(120)),
          SafeArea(bottom: false, child: child),
        ],
      ),
    ),
  );
}