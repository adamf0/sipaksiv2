import 'package:flutter/material.dart';

class Label extends StatelessWidget {
  final String title;
  final bool requirement;
  final double textSize;
  final double requirementSize;

  const Label({
    super.key,
    required this.title,
    this.requirement = false,
    this.textSize = 16,
    this.requirementSize = 16,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: title,
            style: TextStyle(
              // fontWeight: FontWeight.bold,
              fontSize: textSize,
              color: Colors.grey.shade800,
            ),
          ),
          TextSpan(
            text: requirement ? " *" : "  (opsional)",
            style: TextStyle(
              fontWeight: requirement ? FontWeight.bold : FontWeight.w300,
              fontSize: requirementSize,
              color: requirement ? Colors.red : Colors.grey,
            ),
          ),
        ],
      ),
      softWrap: true,
      overflow: TextOverflow.visible,
    );
  }
}
