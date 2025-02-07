import 'dart:math';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/custom_paints/clock_custom_paint.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomClockAnimation extends StatefulWidget {
  final String time; // Format: HH:mm
  final bool loading;
  final Color? color;

  const CustomClockAnimation({
    super.key,
    required this.time,
    this.loading = false,
    this.color = kblack,
  });

  @override
  State<CustomClockAnimation> createState() => _CustomClockAnimationState();
}

class _CustomClockAnimationState extends State<CustomClockAnimation>
    with SingleTickerProviderStateMixin {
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
  void didUpdateWidget(CustomClockAnimation oldWidget) {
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

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return CustomPaint(
          size: Size(20.h, 20.h),
          painter: ClockPainter(
            color: widget.color,
            hour: hour,
            minute: minute,
            loading: widget.loading,
            rotationAngle: widget.loading ? _animation.value : 0,
          ),
        );
      },
    );
  }
}
