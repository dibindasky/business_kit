import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

showConfirmationDialog(
  BuildContext context, {
  String? title,
  bool noButton = false,
  String? heading,
  Widget? content,
  String? actionButton,
  void Function()? onPressed,
}) async {
  return showDialog(
    context: context,
    builder: (context) => Dialog(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: kBorderRadius10,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title ?? '',
              style: Theme.of(context)
                  .textTheme
                  .displayMedium
                  ?.copyWith(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            // SizedBox(
            //   height: 120,
            //   child: Image.asset('asset/images/yes_or_no.png'),
            // ),
            adjustHieght(10.h),
            Text(heading ?? '',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.displaySmall),
            adjustWidth(15.h),
            FittedBox(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 30),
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
                      onPressed?.call(); // Invoke onPressed function
                      GoRouter.of(context).pop(false);
                    },
                    child: Text(
                      actionButton ?? '',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  const SizedBox(width: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
