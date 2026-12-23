
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Centered icon, title and message for an empty list.
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title, message;
  final bool showArrow; // curly arrow pointing to the add button

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.showArrow = false,
  });

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) => SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: box.maxHeight),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 36),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 110, color: Colors.grey.shade400),
              const SizedBox(height: 24),
              Text(title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.chipSelected)),
              const SizedBox(height: 6),
              Text(message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 15, height: 1.4, color: AppColors.muted)),
              if (showArrow)
                const Align(
                  alignment: Alignment.centerRight,
                  child: CustomPaint(size: Size(120, 120), painter: _CurlyArrow()),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _CurlyArrow extends CustomPainter {
  const _CurlyArrow();

  @override
  void paint(Canvas canvas, Size s) {
    final paint = Paint()
      ..color = Colors.grey
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final w = s.width, h = s.height;
    final path = Path()
      ..moveTo(w * .25, 0)
      ..cubicTo(-w * .2, h * .35, w * .15, h * .65, w * .4, h * .4)
      ..cubicTo(w * .5, h * .2, 0, h * .35, w * .2, h * .65)
      ..cubicTo(w * .5, h, w * .6, h * .5, w * .85, h * .7)
      ..quadraticBezierTo(w, h * .8, w * .9, h * .95)
      ..moveTo(w * .82, h * .84)
      ..lineTo(w * .9, h * .95)
      ..lineTo(w, h * .86);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}