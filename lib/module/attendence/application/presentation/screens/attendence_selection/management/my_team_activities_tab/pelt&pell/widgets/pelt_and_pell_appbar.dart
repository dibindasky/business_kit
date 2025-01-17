import 'package:bizkit/core/routes/route_generator.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class AttendenceMsPeltAndPellAppbar extends StatelessWidget {
  final String title;
  final bool? fromChangePeltAndPell;
  const AttendenceMsPeltAndPellAppbar(
      {super.key, required this.title, this.fromChangePeltAndPell = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: () {
                GoRouter.of(context).pop(context);
              },
              child: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.onPrimary,
                child: Icon(
                  Icons.arrow_back_ios_new,
                  size: 18.sp,
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),
            ),
            adjustWidth(20.w),
            Text(
              title,
              style: Theme.of(context).textTheme.displayMedium,
            )
          ],
        ),
        fromChangePeltAndPell == true
            ? kempty
            : Row(
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: klightgrey),
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                      child: const Icon(
                        Icons.search,
                        size: 22,
                      ),
                    ),
                  ),
                  adjustWidth(10.w),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: klightgrey),
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                      child: PopupMenuButton(
                        itemBuilder: (context) {
                          return [
                            PopupMenuItem(
                              child: TextButton(
                                onPressed: () async {},
                                child: Text(
                                  "Change PELT",
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                              ),
                            ),
                            PopupMenuItem(
                              child: TextButton(
                                onPressed: () async {},
                                child: Text(
                                  "Select Employee",
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                              ),
                            ),
                            PopupMenuItem(
                              child: TextButton(
                                onPressed: () async {},
                                child: Text(
                                  "Archived",
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                              ),
                            ),
                          ];
                        },
                      ),
                    ),
                  ),
                ],
              )
      ],
    );
  }
}
