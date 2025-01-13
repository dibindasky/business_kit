import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../utils/constants/constant.dart';
import '../../../../../../../../utils/widgets/event_button.dart';
import '../../../../../controller/home/home_controller.dart';

showClockInSuccessDialog({required BuildContext context}) {
  final controller = Get.find<AttendenceHomeConroller>();
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: AlertDialog(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: SizedBox(
            width: 300.w,
            height: 300.h,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              mainAxisSize: MainAxisSize.max,
              children: [
                Stack(
                  children: [
                    Column(
                      // mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          clockInSuccessDialogimg,
                          width: 120,
                          height: 120,
                          fit: BoxFit.cover,
                        ),
                        adjustHieght(13.h),
                        Text('Attendance Successful!',
                            style: Theme.of(context).textTheme.displayMedium),
                        adjustHieght(14.h),
                        Text(
                            "Great job! Your attendance has been successfully recorded. You're all set for today.",
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(color: kGreyNormal)),
                        adjustHieght(10.h),
                        EventButton(
                          color: const LinearGradient(
                            colors: [kblack, kblack],
                          ),
                          borderRadius: 5,
                          textColr: kwhite,
                          text: 'Done',
                          onTap: () {
                            controller.clockinOrClockout();
                            Navigator.of(context).pop();
                          },
                          width: 300.w,
                        ),
                        adjustHieght(12.h),
                        EventButton(
                          borderRadius: 5,
                          color: const LinearGradient(
                            colors: [kblack, kblack],
                          ),
                          textColr: kwhite,
                          text: 'Go to Task Module',
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          width: 300.w,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
