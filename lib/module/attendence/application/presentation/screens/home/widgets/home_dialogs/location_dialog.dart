import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/home_dialogs/outside_or_office_dialog.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../utils/constants/constant.dart';

showTrunOnLocationDialog({required BuildContext context}) {
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Enable Location',
              style: Theme.of(context)
                  .textTheme
                  .displaySmall
                  ?.copyWith(fontSize: 14.sp),
            ),
            GestureDetector(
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
            )
          ],
        ),
        content: SizedBox(
          width: 300.w,
          height: 240.h,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [
              Stack(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        clockInLocationDialogimg,
                        width: 180,
                        height: 150,
                        fit: BoxFit.cover,
                      ),
                      adjustHieght(10.h),
                      Text(
                        'Enable Location for Seamless Attendance',
                        style: Theme.of(context).textTheme.displaySmall,
                        textAlign: TextAlign.center,
                      ),
                      adjustHieght(10.h),
                      EventButton(
                        text: 'Trun on location',
                        textColr: kwhite,
                        onTap: () {
                          Navigator.of(context).pop();
                          showOutSideOrOfficeDialog(context: context);
                        },
                        color: const LinearGradient(
                          colors: [
                            kblack,
                            kblack,
                          ],
                        ),
                        width: 300.w,
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
