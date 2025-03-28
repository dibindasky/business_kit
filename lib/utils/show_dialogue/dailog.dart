import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
// import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

Future<dynamic> showConfirmationDialog(
  BuildContext context, {
  String? title,
  bool noButton = false,
  String? heading,
  Widget? content,
  String? actionButton,
  void Function()? onPressed,
}) async {
  return await showDialog(
    context: context,
    builder: (context) {
      return Dialog(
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
              Text(heading ?? '',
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
                          side: const BorderSide(color: kneon),
                          backgroundColor: knill,
                          overlayColor: knill

                          // padding: const EdgeInsets.symmetric(horizontal: 40),
                          ),
                      onPressed: () {
                        GoRouter.of(context).pop();
                      },
                      child: Text(
                        'Cancel',
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall
                            ?.copyWith(color: kneon),
                      ),
                    ),
                  ),
                  adjustWidth(10),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Theme.of(context).colorScheme.primary,
                          overlayColor: knill
                          // padding: const EdgeInsets.symmetric(horizontal: 40),
                          ),
                      onPressed: () {
                        onPressed?.call(); // Invoke onPressed function
                        GoRouter.of(context).pop(false);
                      },
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          actionButton ?? '',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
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
      );

      // return Dialog(
      //   shape: RoundedRectangleBorder(
      //     borderRadius: BorderRadius.circular(18.14),
      //   ),
      //   child: Container(
      //     padding: const EdgeInsets.all(20),
      //     decoration: BoxDecoration(
      //       borderRadius: BorderRadius.circular(16),
      //     ),
      //     child: Column(
      //       mainAxisSize: MainAxisSize.min,
      //       children: [
      //         Text(
      //           heading ?? '',
      //           textAlign: TextAlign.center,
      //           style: Theme.of(context).textTheme.displaySmall,
      //         ),
      //         adjustHieght(13.h),
      //         Row(
      //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //           children: [
      //             Expanded(
      //               child: ElevatedButton(
      //                 onPressed: () => GoRouter.of(context).pop(),
      //                 style: ElevatedButton.styleFrom(
      //                   overlayColor: knill,
      //                   elevation: 0,
      //                   backgroundColor: kwhite,
      //                   foregroundColor: knill,
      //                   surfaceTintColor: knill,
      //                   side: const BorderSide(color: kneon),
      //                   shape: RoundedRectangleBorder(
      //                     borderRadius: BorderRadius.circular(24),
      //                   ),
      //                   padding: const EdgeInsets.symmetric(
      //                       vertical: 12, horizontal: 10),
      //                 ),
      //                 child: Text('Cancel',
      //                     style: Theme.of(context)
      //                         .textTheme
      //                         .displaySmall
      //                         ?.copyWith(color: kneon, fontSize: 11.sp)),
      //               ),
      //             ),
      //             adjustWidth(10.w),
      //             Expanded(
      //               child: ElevatedButton(
      //                 onPressed: () {
      //                   onPressed?.call(); // Invoke onPressed function
      //                   GoRouter.of(context).pop(false);
      //                 },
      //                 style: ElevatedButton.styleFrom(
      //                   elevation: 0,
      //                   backgroundColor: kneon,
      //                   overlayColor: knill,
      //                   foregroundColor: knill,
      //                   surfaceTintColor: knill,
      //                   shape: RoundedRectangleBorder(
      //                     borderRadius: BorderRadius.circular(24),
      //                   ),
      //                   padding: const EdgeInsets.symmetric(
      //                       vertical: 12, horizontal: 10),
      //                 ),
      //                 child: Text(actionButton ?? '',
      //                     style: Theme.of(context)
      //                         .textTheme
      //                         .bodySmall
      //                         ?.copyWith(fontSize: 11.sp)),
      //               ),
      //             ),
      //           ],
      //         ),
      //       ],
      //     ),
      //   ),
      // );
    },
  );
}
