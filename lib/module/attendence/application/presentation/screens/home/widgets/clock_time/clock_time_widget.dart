import 'dart:math';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class ClockInCard extends StatefulWidget {
  final String time; // Format: HH:mm
  final bool loading;

  const ClockInCard({
    super.key, 
    required this.time,
    this.loading = false,
  });

  @override
  State<ClockInCard> createState() => _ClockInCardState();
}

class _ClockInCardState extends State<ClockInCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _animation = Tween<double>(
      begin: 0,
      end: 2 * pi,
    ).animate(_controller);

    if (widget.loading) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(ClockInCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.loading != oldWidget.loading) {
      if (widget.loading) {
        _controller.repeat();
      } else {
        _controller.stop();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List timeParts = widget.time.split(":");
    final int hour = int.parse(timeParts[0]) % 12;
    final int minute = int.parse(timeParts[1]);

    return Container(
      width: 120,
      height: 140,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5)],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return CustomPaint(
                size: const Size(40, 40),
                painter: ClockPainter(
                  hour: hour,
                  minute: minute,
                  loading: widget.loading,
                  rotationAngle: widget.loading ? _animation.value : 0,
                ),
              );
            },
          ),
          const SizedBox(height: 8),
          Text(
            widget.loading ? "Loading..." : widget.time,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: kblack,
            ),
          ),
          const Text(
            "Clock-In",
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class ClockPainter extends CustomPainter {
  final int hour;
  final int minute;
  final bool loading;
  final double rotationAngle;

  ClockPainter({
    required this.hour,
    required this.minute,
    this.loading = false,
    this.rotationAngle = 0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final paintCircle = Paint()
      ..color = Colors.grey.shade400
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    canvas.drawCircle(center, radius, paintCircle);

    final paintHourHand = Paint()
      ..color = Colors.black
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final paintMinuteHand = Paint()
      ..color = Colors.black
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    if (loading) {
      // When loading, both hands rotate together
      final baseAngle = rotationAngle - pi / 2;
      
      final hourHandEnd = Offset(
        center.dx + radius * 0.5 * cos(baseAngle),
        center.dy + radius * 0.5 * sin(baseAngle),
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