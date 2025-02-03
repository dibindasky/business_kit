import 'package:animate_do/animate_do.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ClocksContainerWidget extends StatelessWidget {
  final String imageUrl;
  final String text1;
  final String text2;
  final bool decoration;
  final Color? color;
  const ClocksContainerWidget({
    super.key,
    required this.imageUrl,
    required this.text1,
    required this.text2,
    this.color,
    this.decoration = false,
  });

  @override
  Widget build(BuildContext context) {
    return decoration ? _card(context) : FadeIn(child: _card(context));
  }

  Card _card(BuildContext context) {
    return Card(
      elevation: 0,
      child: SizedBox(
        width: 90.w,
        height: 80.h,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imageUrl,
              width: 35,
              height: 30,
              color: color ?? kblack,
            ),
            adjustHieght(8.h),
            Text(
              text1,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    fontSize: 14.sp,
                    color: color,
                  ),
            ),
            Text(
              text2,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    fontSize: 11.sp,
                  ),
            ),
            adjustHieght(4.h),
          ],
        ),
      ),
    );
  }
}
