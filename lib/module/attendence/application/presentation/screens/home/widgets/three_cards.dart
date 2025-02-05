import 'package:bizkit/module/attendence/application/controller/home/home_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class AttendanceMiddleThreeTile extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final attendaceHomeController = Get.find<AttendenceHomeConroller>();
    final bool center = alignment == Alignment.center;
    return AnimatedAlign(
      alignment: alignment,
      duration: attendaceHomeController.animationDuration,
      child: InkWell(
        onTap: onTap,
        child: AnimatedContainer(
          height: center ? 90.h : 65.h,
          width: center ? 90.h : 65.h,
          duration: attendaceHomeController.animationDuration,
          margin: EdgeInsets.only(
              bottom: 20,
              left: alignment == Alignment.centerLeft ? 20 : 0,
              right: alignment == Alignment.centerRight ? 20 : 0),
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
                child: image
                    ? Image.asset(icon)
                    : Lottie.asset(icon,
                        repeat: repeat,
                        fit: BoxFit.contain,
                        frameRate: const FrameRate(25),
                        height: 10.h),
              ),
              if (center)
                Text(
                  label,
                  style: Theme.of(context).textTheme.displaySmall,
                )
            ],
          ),
        ),
      ),
    );
  }
}
