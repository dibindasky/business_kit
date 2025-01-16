import 'package:bizkit/core/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../../../utils/constants/colors.dart';

class AttendenceMsCalendarAppbar extends StatelessWidget {
  const AttendenceMsCalendarAppbar({super.key});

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
              'Calendar',
              style: Theme.of(context).textTheme.displayMedium,
            )
          ],
        ),
        GestureDetector(
          onTap: () {
            GoRouter.of(context).pushNamed(Routes.attendenceMsAddNewHoliday);
          },
          child: CircleAvatar(
            radius: 25,
            backgroundColor: kGreyNormal.withOpacity(0.3),
            child: const CircleAvatar(
              backgroundColor: kGreyDark,
              radius: 17,
              child: Icon(
                Icons.add,
                color: neonShade,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
