import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../utils/constants/constant.dart';
import '../../../../../../../../utils/widgets/event_button.dart';
import 'clockin_success_dialog.dart';

showTimeMangementDialog({required BuildContext context}) {
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        content: SingleChildScrollView(
          child: SizedBox(
            width: 300.w,
            height: 350.h,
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
                          clockInTimeManagementDialogimg,
                          width: 200,
                          height: 210,
                          fit: BoxFit.cover,
                        ),
                        adjustHieght(10.h),
                        Text(
                          'You are late by 20mins. Deductions may be  applicable.',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(color: kGreyNormal),
                          textAlign: TextAlign.center,
                        ),
                        adjustHieght(12.h),
                        GestureDetector(
                          onTap: () {},
                          child: SizedBox(
                            width: 300.w,
                            height: 40.h,
                            child: TextField(
                              style: Theme.of(context).textTheme.displaySmall,
                              decoration: InputDecoration(
                                hintText: 'State your reason here',
                                hintStyle:
                                    Theme.of(context).textTheme.displaySmall,
                                border: InputBorder.none,
                              ),
                              autofocus: false,
                            ),
                          ),
                        ),
                        adjustHieght(14.h),
                        EventButton(
                          text: 'Check In',
                          textColr: kwhite,
                          onTap: () {
                            Navigator.of(context).pop();
                            showClockInSuccessDialog(context: context);
                          },
                          color: const LinearGradient(
                            colors: [kblack, kblack],
                          ),
                          width: 300.w,
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                    Positioned(
                        // left: 20,
                        top: 0,
                        right: 4,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          child: const CircleAvatar(
                            radius: 20,
                            backgroundColor: kblack,
                            child: Icon(
                              Icons.close,
                              size: 18,
                              color: kwhite,
                            ),
                          ),
                        )),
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
