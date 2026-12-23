
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Dashed tap area for adding documents.
class UploadBox extends StatelessWidget {
  final VoidCallback onTap;
  const UploadBox({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: const _DashedBorder(),
    child: InkWell(
      onTap: onTap,
      child: const Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: Column(
          children: [
            Icon(Icons.file_upload, color: AppColors.brand, size: 32),
            SizedBox(height: 6),
            Text('Upload Documents', style: TextStyle(fontSize: 16, color: AppColors.link)),
            SizedBox(height: 8),
            Text('Max file size : 2MB', style: TextStyle(fontSize: 11, color: AppColors.muted)),
          ],
        ),
      ),
    ),
  );
}

class _DashedBorder extends CustomPainter {
  const _DashedBorder();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.shade400
      ..style = PaintingStyle.stroke;
    final path = Path()..addRect(Offset.zero & size);
    for (final metric in path.computeMetrics()) {
      for (double d = 0; d < metric.length; d += 14) {
        canvas.drawPath(metric.extractPath(d, d + 8), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}