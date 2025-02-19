import 'package:bizkit/module/attendence/application/controller/report/report_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../../core/routes/routes.dart';
import '../../../../../../../../../utils/constants/colors.dart';

class AttendenceReportAppbar extends StatelessWidget {
  final String title;
  const AttendenceReportAppbar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final reportController = Get.find<ReportController>();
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
        Padding(
          padding: const EdgeInsets.only(left: 100),
          child: GestureDetector(
            onTap: () {
              GoRouter.of(context).pushNamed(Routes.attendenceCreateNewReport);
              reportController.fetchDepartmentReport();
            },
            child: Text(
              'New Report',
              style: Theme.of(context).textTheme.displayMedium,
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            GoRouter.of(context).pushNamed(Routes.attendenceReportHistory);
          },
          child: Container(
            width: 45.w,
            height: 45.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: klightgrey),
              color: Theme.of(context).colorScheme.onTertiary,
            ),
            child: const Icon(
              Icons.history,
              size: 25,
            ),
          ),
        )
      ],
    );
  }
}
