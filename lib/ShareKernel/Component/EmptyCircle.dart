import 'dart:math' as Math;
import 'package:flutter/material.dart';

class EmptyCircle extends StatelessWidget {
  final double size;
  final double strokeWidth;
  final Color color;

  const EmptyCircle({
    super.key,
    required this.size,
    this.strokeWidth = 1.5,
    this.color = Colors.grey,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size,
            height: size,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
          CustomPaint(
            size: Size(size, size),
            painter:
                _EmptyCirclePainter(color: color, strokeWidth: strokeWidth),
            child: Center(
              child: Icon(
                Icons.people_alt,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyCirclePainter extends CustomPainter {
  final Color color;
  final double strokeWidth;

  _EmptyCirclePainter({required this.color, required this.strokeWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    const double dashWidth = 6;
    const double dashSpace = 4;

    final radius = (size.width / 2) - strokeWidth;
    final circumference = 2 * Math.pi * radius;
    final dashCount = (circumference / (dashWidth + dashSpace)).floor();

    final double angleStep = 2 * Math.pi / dashCount;

    for (int i = 0; i < dashCount; i++) {
      final startAngle = i * angleStep;
      final x1 = size.width / 2 + radius * Math.cos(startAngle);
      final y1 = size.height / 2 + radius * Math.sin(startAngle);

      final x2 = size.width / 2 +
          radius *
              Math.cos(startAngle +
                  angleStep * (dashWidth / (dashWidth + dashSpace)));
      final y2 = size.height / 2 +
          radius *
              Math.sin(startAngle +
                  angleStep * (dashWidth / (dashWidth + dashSpace)));

      canvas.drawLine(Offset(x1, y1), Offset(x2, y2), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
