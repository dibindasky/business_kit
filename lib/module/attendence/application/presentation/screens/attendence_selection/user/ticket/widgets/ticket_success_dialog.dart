import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../../utils/constants/constant.dart';
import '../../../../../../../../../utils/widgets/event_button.dart';

showTicketSuccessDialog({required BuildContext context}) {
  return showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        content: SizedBox(
          width: 300.w,
          height: 245.h,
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
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                      adjustHieght(13.h),
                      Text(
                        'Reported Successfully',
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                      adjustHieght(14.h),
                      Text(
                        "Your report  is in process with the HR Department. Please be patient as it may take some time. Thank you for your understanding.",
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      adjustHieght(10.h),
                      EventButton(
                        color: neonNewLinearGradient,
                        textColr: kwhite,
                        text: 'Done',
                        onTap: () {
                          GoRouter.of(context).pop(context);
                          GoRouter.of(context).pop(context);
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
      );
    },
  );
}
