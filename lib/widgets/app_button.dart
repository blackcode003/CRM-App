import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppButton extends StatelessWidget {
  final String label;
  final bool loading;
  final bool showArrow;
  final VoidCallback onPressed;
  const AppButton({super.key, required this.label, required this.onPressed, this.loading = false, this.showArrow = true});

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    height: 52,
    decoration: BoxDecoration(
      gradient: AppColors.brandGradient,
      borderRadius: BorderRadius.circular(6),
      boxShadow: const [
        BoxShadow(color: Color(0x33000000), blurRadius: 8, offset: Offset(0, 3)),
      ],
    ),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(6),
        onTap: loading ? null : onPressed,
        child: Center(
          child: loading
              ? const SizedBox.square(
            dimension: 22,
            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
          )
              : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
              if (showArrow) ...const [
                SizedBox(width: 12),
                Icon(Icons.arrow_forward, color: Colors.white, size: 20),
              ],
            ],
          ),
        ),
      ),
    ),
  );
}