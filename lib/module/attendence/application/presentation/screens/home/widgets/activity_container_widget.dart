import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../utils/constants/colors.dart';
import '../../../../../../../utils/constants/constant.dart';

class AttendenceActivityContainerWidget extends StatelessWidget {
  final String title;
  final String subTitle;
  final IconData icon;
  final String trailingTime;
  final String trailingStatus;
  final double width;
  final double height;
  final VoidCallback? onTap;
  final Color? color;

  const AttendenceActivityContainerWidget({
    super.key,
    required this.title,
    required this.subTitle,
    required this.icon,
    required this.trailingTime,
    required this.trailingStatus,
    this.color,
    this.height = 65,
    this.width = 200,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInDown(
      from: 20,
      child: Card(
        elevation: 0,
        child: Container(
          width: width.w,
          height: height.h,
          decoration: BoxDecoration(
            // color: color,
            borderRadius: kBorderRadius20,
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: kBorderRadius20,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: title == 'Clock-In'
                              ? const Color(0xFFE3F8E9) // Light green for login
                              : title == 'Clock-Out'
                                  ? const Color(
                                      0xFFFEC8C3) // Light red for logout
                                  : kneonShade.withOpacity(0.3),
                          child: Icon(
                            icon,
                            size: 18,
                            color: title == 'Clock-In'
                                ? Colors.green // Green for login
                                : title == 'Clock-Out'
                                    ? const Color(0xFFFC4C3C) // Red for logout
                                    : kneonShade,
                          ),
                        ),
                        adjustWidth(10.w),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayMedium
                                      ?.copyWith(
                                        fontSize: 12.sp,
                                      )),
                              adjustHieght(3.h),
                              Text(
                                subTitle,
                                maxLines: 3,
                                overflow: TextOverflow.clip,
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(
                                      color: kGreyNormal,
                                      fontSize: 11.sp,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  adjustWidth(10.w),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(trailingTime,
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(fontSize: 14.sp)),
                      adjustHieght(3.h),
                      Text(
                        trailingStatus,
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall
                            ?.copyWith(fontSize: 11.sp, color: kGreyNormal),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
