import 'dart:ui';

import 'package:bizkit/module/attendence/application/controller/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../utils/constants/constant.dart';
import '../../../../../../../../utils/widgets/event_button.dart';

showClockOutSuccessDialog(
    {required BuildContext context,
    required AttendenceHomeConroller attendenceHomeConroller}) {
  return showDialog(
    context: context,
    builder: (context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: AlertDialog(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: SizedBox(
            height: 220.h,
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
                          width: 110,
                          height: 110,
                          fit: BoxFit.cover,
                        ),
                        adjustHieght(13.h),
                        Text(
                          'Clock out Successful!',
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                        adjustHieght(14.h),
                        Text(
                          "You've successfully clocked out. Have a great day!",
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                        adjustHieght(10.h),
                        EventButton(
                          text: 'Done',
                          textColr: kwhite,
                          color: const LinearGradient(colors: [kblack, kblack]),
                          onTap: () {
                            attendenceHomeConroller.clockinOrClockout();
                            GoRouter.of(context).pop();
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
