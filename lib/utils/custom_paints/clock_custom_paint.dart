import 'dart:math';
import 'package:flutter/material.dart';

class ClockPainter extends CustomPainter {
  final int hour;
  final int minute;
  final bool loading;
  final double rotationAngle;
  final Color? color;

  ClockPainter(
      {required this.hour,
      required this.minute,
      this.loading = false,
      this.rotationAngle = 0,
      this.color = Colors.black});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final paintCircle = Paint()
      ..color = color!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawCircle(center, radius, paintCircle);

    final paintHourHand = Paint()
      ..color = color!
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    final paintMinuteHand = Paint()
      ..color = color!
      ..strokeWidth = 1
      ..strokeCap = StrokeCap.round;

    if (loading) {
      // When loading, both hands rotate together
      final baseAngle = rotationAngle - pi / 2;

      final hourHandEnd = Offset(
        center.dx + radius * 0.5 * cos(baseAngle / 12),
        center.dy + radius * 0.5 * sin(baseAngle / 12),
      );

      final minuteHandEnd = Offset(
        center.dx + radius * 0.7 * cos(baseAngle),
        center.dy + radius * 0.7 * sin(baseAngle),
      );

      canvas.drawLine(center, hourHandEnd, paintHourHand);
      canvas.drawLine(center, minuteHandEnd, paintMinuteHand);
    } else {
      // Normal clock display
      double hourAngle = (hour * 30 + minute * 0.5) * pi / 180;
      double minuteAngle = (minute * 6) * pi / 180;

      final hourHandEnd = Offset(
        center.dx + radius * 0.5 * cos(hourAngle - pi / 2),
        center.dy + radius * 0.5 * sin(hourAngle - pi / 2),
      );

      final minuteHandEnd = Offset(
        center.dx + radius * 0.7 * cos(minuteAngle - pi / 2),
        center.dy + radius * 0.7 * sin(minuteAngle - pi / 2),
      );

      canvas.drawLine(center, hourHandEnd, paintHourHand);
      canvas.drawLine(center, minuteHandEnd, paintMinuteHand);
    }
  }

  @override
  bool shouldRepaint(ClockPainter oldDelegate) =>
      oldDelegate.hour != hour ||
      oldDelegate.minute != minute ||
      oldDelegate.loading != loading ||
      oldDelegate.rotationAngle != rotationAngle;
}
