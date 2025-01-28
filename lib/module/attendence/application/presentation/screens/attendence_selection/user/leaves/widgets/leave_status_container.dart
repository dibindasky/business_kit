import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../../utils/constants/constant.dart';

class AttendenceLeaveStatusContainer extends StatelessWidget {
  final String title;
  final String subtitle;
  const AttendenceLeaveStatusContainer(
      {super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return FadeInDown(
      from: 30,
      animate: true,
      child: Card(
        child: Container(
          decoration: BoxDecoration(
            gradient: neonNewLinearGradient,
            borderRadius: kBorderRadius10,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(fontSize: 14.sp),
                ),
                adjustHieght(5.h),
                Text(subtitle,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(fontSize: 14.sp)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
