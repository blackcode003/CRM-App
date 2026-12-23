
import 'package:flutter/material.dart';
import 'gradient_header.dart';

/// Gradient bar with a back button and a centered title.
class PageHeader extends StatelessWidget {
  final String title;
  const PageHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) => GradientHeader(
    child: SizedBox(
      height: 60,
      child: Row(
        children: [
          const BackButton(color: Colors.white),
          Expanded(
            child: Text(title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: Colors.white, fontSize: 19, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: 48), // balances the back button
        ],
      ),
    ),
  );
}