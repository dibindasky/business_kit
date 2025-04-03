import 'package:bizkit/module/attendence/application/controller/home/home_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class AttendanceMiddleThreeTile extends StatefulWidget {
  const AttendanceMiddleThreeTile({
    super.key,
    this.repeat = false,
    required this.alignment,
    required this.icon,
    required this.onTap,
    this.label = '',
    this.image = false,
  });

  final bool repeat;
  final Alignment alignment;
  final String icon;
  final VoidCallback onTap;
  final String label;
  final bool image;

  @override
  State<AttendanceMiddleThreeTile> createState() =>
      _AttendanceMiddleThreeTileState();
}

class _AttendanceMiddleThreeTileState extends State<AttendanceMiddleThreeTile> {
  bool tapDown = false;
  final durationButtonTap = const Duration(milliseconds: 50);

  @override
  Widget build(BuildContext context) {
    final attendaceHomeController = Get.find<AttendenceHomeConroller>();
    final bool center = widget.alignment == Alignment.center;
    return AnimatedAlign(
      alignment: widget.alignment,
      duration: attendaceHomeController.animationDuration,
      child: GestureDetector(
        onTap: widget.onTap,
        onTapDown: (details) => setState(() {
          tapDown = true;
        }),
        onTapUp: (details) => setState(() {
          tapDown = false;
        }),
        onTapCancel: () => setState(() {
          tapDown = false;
        }),
        child: AnimatedOpacity(
          duration: durationButtonTap,
          opacity: tapDown ? 0.7 : 1,
          child: AnimatedContainer(
            height: (center ? 90.h : 65.h) - (tapDown ? 1.h : 0),
            width: (center ? 90.h : 65.h) - (tapDown ? 1.h : 0),
            duration: attendaceHomeController.animationDuration,
            margin: EdgeInsets.only(
                bottom: 20,
                left: widget.alignment == Alignment.centerLeft ? 20 : 0,
                right: widget.alignment == Alignment.centerRight ? 20 : 0),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 10,
                    spreadRadius: -5,
                  )
                ],
                gradient: const LinearGradient(
                    colors: [kwhite, kneon],
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight),
                borderRadius: kBorderRadius25),
            child: Column(
              children: [
                Expanded(
                  flex: 3,
                  child: widget.image
                      ? Image.asset(
                          widget.icon,
                          width: 65.w,
                        )
                      : Lottie.asset(widget.icon,
                          repeat: widget.repeat,
                          fit: BoxFit.contain,
                          frameRate: const FrameRate(25),
                          height: 10.h),
                ),
                // if (center)
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      widget.label,
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
