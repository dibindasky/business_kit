import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/break.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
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
  final bool breakLoading;
  final VoidCallback? breakInTap;
  final Break? breaks;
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
    this.breakInTap,
    this.breakLoading = false,
    this.breaks,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      child: Container(
        width: width.w,
        height: height.h,
        decoration: BoxDecoration(
          // color: color,
          borderRadius: kBorderRadius20,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: const Color(0xFFFEC8C3),
                    child: Icon(
                      icon,
                      size: 18,
                      color: const Color(0xFFFC4C3C),
                    ),
                  ),
                  adjustWidth(10.w),
                  Column(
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
                        style:
                            Theme.of(context).textTheme.displaySmall?.copyWith(
                                  color: kGreyNormal,
                                  fontSize: 11.sp,
                                ),
                      ),
                    ],
                  ),
                ],
              ),
              if (breakInTap != null && breakLoading)
                const LoadingLineSpinFadeLoaderAnimation(width: 0.1)
              else if (breakInTap != null)
                InkWell(
                  onTap: breakInTap,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: kgrey.withOpacity(0.2),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          )
                        ],
                        color: koffWhite,
                        borderRadius: kBorderRadius10,
                        border: Border.all(color: neonShade)),
                    child: Text('Break In',
                        style: Theme.of(context).textTheme.displaySmall),
                  ),
                )
              else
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
    );
  }
}
