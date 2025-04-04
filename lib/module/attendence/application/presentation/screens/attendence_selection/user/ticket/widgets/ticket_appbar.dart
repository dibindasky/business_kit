import 'package:bizkit/module/attendence/application/controller/ticket/ticket_controller.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/department_report_model/department.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../../../../../core/routes/routes.dart';
import '../../../../../../../../../utils/constants/colors.dart';

class AttendenceReportAppbar extends StatelessWidget {
  final String title;
  const AttendenceReportAppbar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final reportController = Get.find<TicketController>();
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
        !reportController.fromAdmin
            ? GestureDetector(
                onTap: () {
                  GoRouter.of(context)
                      .pushNamed(Routes.attendenceCreateNewReport);
                  reportController.fetchDepartmentReport();
                  reportController.departmentErrorCheckk.value = false;
                  reportController.reportAboutController.clear();
                  reportController.reportSolutionController.clear();
                  reportController.reportDocuments.clear();
                  reportController.selectedDepartment.value = Department();
                  reportController.departmentErrorCheckk.value = true;
                  reportController.selectedFiles.clear();
                },
                child: Container(
                  width: 45.w,
                  height: 45.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: klightgrey),
                    color: Theme.of(context).colorScheme.onTertiary,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Center(
                      child: Icon(
                        Iconsax.add,
                        color: Theme.of(context).primaryColor,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              )
            : const SizedBox(),
      ],
    );
  }
}
