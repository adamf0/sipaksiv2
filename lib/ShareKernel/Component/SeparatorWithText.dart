import 'package:flutter/material.dart';

class SeparatorWithText extends StatelessWidget {
  final String text;
  final double thickness;
  final Color color;
  final TextStyle? textStyle;

  const SeparatorWithText({
    super.key,
    required this.text,
    this.thickness = 1,
    this.color = Colors.grey,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: color,
            thickness: thickness,
            endIndent: 8,
          ),
        ),
        Text(
          text,
          style: textStyle ??
              const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Colors.black54,
              ),
        ),
        Expanded(
          child: Divider(
            color: color,
            thickness: thickness,
            indent: 8,
          ),
        ),
      ],
    );
  }
}
