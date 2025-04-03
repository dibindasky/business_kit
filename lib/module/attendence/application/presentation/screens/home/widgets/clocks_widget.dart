import 'package:animate_do/animate_do.dart';
import 'package:bizkit/utils/animations/custom_clock_animation.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ClocksContainerWidget extends StatelessWidget {
  final String text1;
  final String text2;
  final bool decoration;
  final Color? color;
  final bool useText;
  final bool loading;
  const ClocksContainerWidget({
    super.key,
    required this.text1,
    required this.text2,
    this.color,
    this.useText = true,
    this.decoration = false,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return decoration ? _card(context) : FadeIn(child: _card(context));
  }

  Card _card(BuildContext context) {
    return Card(
      elevation: 0,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
        // width: 90.w,
        // height: 80.h,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            adjustHieght(4.h),
            CustomClockAnimation(
                time: useText ? text1 : '09:00',
                color: color,
                loading: loading),
            adjustHieght(8.h),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                text1,
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontSize: 14.sp,
                      color: color,
                    ),
              ),
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                text2,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontSize: 11.sp,
                    ),
              ),
            ),
            adjustHieght(4.h),
          ],
        ),
      ),
    );
  }
}
