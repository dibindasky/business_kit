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
    required VoidCallback onTap}) async {
  return showDialog(
    context: context,
    builder: (context) => Dialog(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: kBorderRadius10,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title ?? '',
              style: Theme.of(context)
                  .textTheme
                  .displayMedium
                  ?.copyWith(fontSize: 13.sp),
            ),
            // SizedBox(
            //   height: 140,
            //   child: Image.asset('asset/images/yes_or_no.png'),
            // ),
            adjustHieght(10.h),
            Text(description ?? '',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontSize: 11.sp,
                    )),
            adjustHieght(6.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // const SizedBox(width: 30),
                adjustWidth(15),
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: kGreyNormal),
                        backgroundColor: knill,
                        overlayColor: knill

                        // padding: const EdgeInsets.symmetric(horizontal: 40),
                        ),
                    onPressed: () {
                      GoRouter.of(context).pop();
                    },
                    child: Text(
                      'Cancel',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ),
                ),
                adjustWidth(10),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        overlayColor: knill
                        // padding: const EdgeInsets.symmetric(horizontal: 40),
                        ),
                    onPressed: () {
                      onTap?.call(); // Invoke onPressed function
                      GoRouter.of(context).pop(false);
                    },
                    child: Text(
                      buttonText ?? '',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ),
                ),
                adjustWidth(15),
                // const SizedBox(width: 20),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
