
import 'package:flutter/material.dart';

/// Round number keys, 3 per row. Scales down to fit the space it gets.
class DialPad extends StatelessWidget {
  final ValueChanged<String> onKey;
  const DialPad({super.key, required this.onKey});

  static const _rows = [
    [('1', ''), ('2', 'ABC'), ('3', 'DEF')],
    [('4', 'GHI'), ('5', 'JKL'), ('6', 'MNO')],
    [('7', 'PQRS'), ('8', 'TUV'), ('9', 'WXYZ')],
    [('*', ''), ('0', '+'), ('#', '')],
  ];

  Widget _key(String digit, String letters) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    child: Material(
      color: Colors.white,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () => onKey(digit),
        onLongPress: digit == '0' ? () => onKey('+') : null,
        child: SizedBox.square(
          dimension: 80,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(digit, style: const TextStyle(fontSize: 30, color: Colors.black)),
              if (letters.isNotEmpty)
                Text(letters, style: const TextStyle(fontSize: 13, color: Colors.black)),
            ],
          ),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    child: Column(
      children: [
        for (final row in _rows)
          Row(children: [for (final (digit, letters) in row) _key(digit, letters)]),
      ],
    ),
  );
}