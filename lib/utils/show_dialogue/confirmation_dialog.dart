import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

showCustomConfirmationDialogue(
    {required BuildContext context,
    required String title,
    Color? buttonColor,
    String? description,
    required String buttonText,
    required VoidCallback onTap}) {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      // backgroundColor: kblack,

      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        decoration: BoxDecoration(
          borderRadius: kBorderRadius10,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .displayMedium
                  ?.copyWith(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            // SizedBox(
            //   height: 150,
            //   child: Image.asset('asset/images/yes_or_no.png'),
            // ),
            adjustHieght(15.h),
            Text(
              description ?? '',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displaySmall,
            ),
            adjustHieght(5.h),
            FittedBox(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kblack,
                    ),
                    onPressed: () {
                      GoRouter.of(context).pop();
                    },
                    child: Text(
                      'Cancel',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  adjustWidth(10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kblack,
                    ),
                    onPressed: () {
                      GoRouter.of(context).pop();
                      onTap();
                    },
                    child: Text(
                      buttonText,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    ),
  );
}
