import 'package:flutter/material.dart';

/// Soft round shape in the top-left corner.
class CornerCircle extends StatelessWidget {
  const CornerCircle({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context).width * 0.95;
    return Positioned(
      top: -size * 0.45,
      left: -size * 0.5,
      child: Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE8F1FC), Color(0xFFFBFDFF)],
          ),
        ),
      ),
    );
  }
}