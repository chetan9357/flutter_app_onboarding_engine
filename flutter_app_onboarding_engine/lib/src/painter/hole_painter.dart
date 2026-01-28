import 'package:flutter/material.dart';

class HolePainter extends CustomPainter {
  final Rect holeRect;

  HolePainter(this.holeRect);

  @override
  void paint(Canvas canvas, Size size) {
    final overlay = Path()..addRect(Rect.fromLTWH(0, 0, size.width, size.height));
    final hole = Path()
      ..addRRect(RRect.fromRectAndRadius(holeRect.inflate(8), const Radius.circular(12)));

    final finalPath = Path.combine(PathOperation.difference, overlay, hole);

    canvas.drawPath(
      finalPath,
      Paint()..color = Colors.black.withOpacity(0.7),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
