
import 'package:flutter/material.dart';

/// Shows an asset image, or its file name until you add the image.
class AssetImageBox extends StatelessWidget {
  final String path;
  final double? width, height;
  const AssetImageBox(this.path, {super.key, this.width, this.height});

  @override
  Widget build(BuildContext context) => Image.asset(
    path,
    width: width,
    height: height,
    fit: BoxFit.contain,
    errorBuilder: (_, __, ___) => SizedBox(
      width: width,
      height: height,
      child: Center(
        child: Text(path.split('/').last,
            style: const TextStyle(color: Colors.grey)),
      ),
    ),
  );
}