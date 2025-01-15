import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/home/home_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ClocksContainerWidget extends StatelessWidget {
  final String imageUrl;
  final String text1;
  final String text2;
  final bool decoration;
  final AttendenceHomeConroller attendenceHomeConroller;
  const ClocksContainerWidget(
      {super.key,
      required this.imageUrl,
      required this.text1,
      required this.text2,
      this.decoration = false,
      required this.attendenceHomeConroller});

  @override
  Widget build(BuildContext context) {
    if (attendenceHomeConroller.clockIn.value) {
      return decoration
          ? Card(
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
                      color: kblack,
                    ),
                    adjustHieght(8.h),
                    Text(
                      text1,
                      style:
                          Theme.of(context).textTheme.displayMedium?.copyWith(
                                fontSize: 14.sp,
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
            )
          : FadeIn(
              child: Card(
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
                        color: kblack,
                      ),
                      adjustHieght(8.h),
                      Text(
                        text1,
                        style: Theme.of(context)
                            .textTheme
                            .displayMedium
                            ?.copyWith(fontSize: 14.sp),
                      ),
                      Text(
                        text2,
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall
                            ?.copyWith(fontSize: 11.sp),
                      ),
                      adjustHieght(4.h),
                    ],
                  ),
                ),
              ),
            );
    } else {
      return FadeIn(
        child: Card(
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
                  color: kblack,
                ),
                adjustHieght(8.h),
                Text(
                  text1,
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium
                      ?.copyWith(fontSize: 12.sp),
                ),
                adjustHieght(2.h),
                Text(
                  text2,
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall
                      ?.copyWith(fontSize: 11.sp),
                ),
                adjustHieght(4.h),
              ],
            ),
          ),
        ),
      );
    }
  }
}
