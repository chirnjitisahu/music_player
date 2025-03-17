import 'package:flutter/material.dart';
import 'dart:math';

class WaveformPainter1 extends CustomPainter {
  final double progress;
  final bool isPlaying;

  WaveformPainter1({
    required this.progress,
    required this.isPlaying,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    final double barWidth = 3;
    final double spaceBetweenBars = 4;
    final double maxHeight = size.height;

    final random = Random();

    for (double i = 0; i < size.width; i += barWidth + spaceBetweenBars) {
      // Generate height based on progress and randomness
      final double barHeight = (maxHeight / 2) *
          (0.5 +
              (random.nextDouble() *
                  (isPlaying ? sin(progress / 1000 + i / 30) : 0.5)));

      canvas.drawLine(
        Offset(i, size.height / 2 - barHeight / 2),
        Offset(i, size.height / 2 + barHeight / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(WaveformPainter1 oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.isPlaying != isPlaying;
}
