import 'dart:ui';

import 'package:bizkit/core/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../../utils/constants/constant.dart';
import '../../../../../../../../../utils/widgets/event_button.dart';

showLeaveSuccessDialog({required BuildContext context}) {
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
            height: 240.h,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              mainAxisSize: MainAxisSize.max,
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
                      'Leave Applied Successfully',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    adjustHieght(14.h),
                    Text(
                      "Your leave request is in process with the HR Department. Please be patient as it may take some time. Thank you for your understanding.",
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(fontSize: 11.sp),
                    ),
                    adjustHieght(10.h),
                    EventButton(
                      color: neonNewLinearGradient,
                      text: 'Done',
                      textColr: kwhite,
                      onTap: () {
                        GoRouter.of(context).pushNamed(Routes.attendenceLeaves);
                        GoRouter.of(context).pop();
                      },
                      width: 300.w,
                    ),
                    // adjustHieght(12.h),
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
