import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/controller/team/team_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/management/my_team_activities_tab/team_timesheet/widgets/employee_timesheet_container.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class EmployesListView extends StatelessWidget {
  const EmployesListView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TeamController>();
    return Expanded(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 1.0, vertical: 8.0),
          child: Obx(() {
            if (controller.teamListLoader.value) {
              return ShimmerLoader(
                height: 100,
                itemCount: 20,
                seprator: kHeight10,
                width: double.infinity,
              );
            } else if (controller.errorTeamListFetching.value ||
                controller.teamMembers.isEmpty) {
              // return const Text('Failed to fetch Team details, please try again');
              return SizedBox(
                height: 390.h,
                child: ErrorRefreshIndicator(
                  onRefresh: () {
                    controller.getTeam(refresh: true);
                  },
                  image: emptyNodata2,
                  errorMessage: 'Failed to fetch Team details, please try again',
                  refreshOrTryAgain: controller.errorTeamListFetching.value,
                ),
              );
            }
            return RefreshIndicator(
              onRefresh: () async {
                await controller.getTeam(refresh: true);
              },
              child: ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                separatorBuilder: (context, index) => const SizedBox(
                  height: 1,
                ),
                itemCount: controller.teamMembers.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final data = controller.teamMembers[index];
                  return GestureDetector(
                    onTap: () {
                      GoRouter.of(context).pushNamed(
                          Routes.attendenceEmployeeAttendanceLastMonthCard,
                          extra: {'employeeName': 'Darrell Steward'});
                    },
                    child: FadeInRight(
                      animate: true,
                      child: EmployeeTimeSheetContainer(
                        employeProfile: data.profilePicture ?? '',
                        attendence: '',
                        employeDesignation: data.designation ?? '',
                        employeName: data.name ?? "",
                        attendenceColor: kgrey,
                      ),
                    ),
                  );
                },
              ),
            );
          }),
        ),
      ),
    );
  }
}
