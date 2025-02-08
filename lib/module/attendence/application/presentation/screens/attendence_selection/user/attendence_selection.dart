import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/widgets/attendence_appbar.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../utils/constants/constant.dart';
import 'widgets/attendence_grid_view.dart';

class AttendenceSelection extends StatelessWidget {
  const AttendenceSelection({super.key});

  @override
  Widget build(BuildContext context) {
    final LeaveController leaveController = Get.find<LeaveController>();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 14.0, right: 14.0, top: 24),
          child: Column(
            children: [
              const AttendenceAppBar(),
              adjustHieght(45.h),
              AttendenceSelectionGridView(
                images: imageUrls,
                titles: titles,
                onTaps: [
                  () {
                    GoRouter.of(context).pushNamed(Routes.attendenceTimeSheet);
                  },
                  () {
                    leaveController.getLeaveStatus();
                    GoRouter.of(context).pushNamed(Routes.attendenceLeaves);
                  },
                  () {
                    GoRouter.of(context).pushNamed(Routes.attendenceRules);
                  },
                  () {
                    GoRouter.of(context).pushNamed(Routes.attendenceReport);
                  },
                  () {
                    GoRouter.of(context).pushNamed(Routes.attendenceCalender);
                  },
                  () {
                    GoRouter.of(context)
                        .pushNamed(Routes.attendencePeltAndPell);
                  },
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
