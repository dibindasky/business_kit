import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../../utils/constants/constant.dart';
import '../../../../../../../../../utils/widgets/event_button.dart';

showSwapLeaveDialog({required BuildContext context}) {
  return showDialog(
    context: context,
    builder: (context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: SizedBox(
            width: 300.w,
            height: 250.h,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              mainAxisSize: MainAxisSize.max,
              children: [
                Stack(
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: GestureDetector(
                        onTap: () {
                          GoRouter.of(context).pop(context);
                        },
                        child: CircleAvatar(
                          backgroundColor: Theme.of(context)
                              .colorScheme
                              .secondary
                              .withOpacity(0.2),
                          child: Icon(
                            Icons.close,
                            size: 18.sp,
                            color: Theme.of(context).colorScheme.onSecondary,
                          ),
                        ),
                      ),
                    ),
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
                          'Swap Leaves?',
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium
                              ?.copyWith(fontSize: 13.sp),
                        ),
                        adjustHieght(14.h),
                        Text(
                          "Do you want to swap with adam for the leaves? note that swap will only approves if other employee accepts",
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                        adjustHieght(10.h),
                        EventButton(
                          color: neonNewLinearGradient,
                          text: 'Swap Leave',
                          onTap: () {
                            GoRouter.of(context).pop();
                            GoRouter.of(context).pop();

                            showSwapLeaveSuccessDialog(context: context);
                          },
                          width: 300.w,
                        ),
                        adjustHieght(12.h),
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

showSwapLeaveSuccessDialog({required BuildContext context}) {
  return showDialog(
    context: context,
    builder: (context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: SizedBox(
            width: 300.w,
            height: 250.h,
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
                          'Swap Schedule Applied Successfully',
                          textAlign: TextAlign.center,
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium
                              ?.copyWith(fontSize: 13.sp),
                        ),
                        adjustHieght(14.h),
                        Text(
                          "Your leave request is in progress with HR and awaits your friend's approval. Please be patient. Thanks!",
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                        adjustHieght(10.h),
                        EventButton(
                          color: neonNewLinearGradient,
                          text: 'Done',
                          onTap: () {
                            GoRouter.of(context).pop();
                          },
                          width: 300.w,
                        ),
                        adjustHieght(5.h),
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
