import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/controller/holiday/holiday_controller.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/application/controller/ticket/ticket_controller.dart';
import 'package:bizkit/module/attendence/application/controller/rule/rules_controller.dart';
import 'package:bizkit/module/attendence/application/controller/team/team_controller.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/department_report_model/department.dart';
import 'package:bizkit/module/module_manager/application/controller/access/access_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../utils/constants/constant.dart';
import '../../user/widgets/attendence_grid_view.dart';

class GridViewSection extends StatelessWidget {
  final TabController tabController;
  const GridViewSection({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    final reportController = Get.find<TicketController>();
    final leavesController = Get.find<LeaveController>();
    final rulesController = Get.find<RulesController>();
    final accessController = Get.find<AccessController>();
    final pellAndPeltController = Get.find<PeltAndPellController>();

    List<void Function()> myActivitiesOnTaps = [
      // my attendance time sheet
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceTimeSheet);
      },
      // leave managemnet
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceLeaves);
        leavesController.getLeaveStatus();
        Get.find<HolidayController>().getHolidays();
      },
      // rules
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceRules);
        rulesController.fetchRules();
      },
      // reports
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceReport);
        reportController.fromTab(false);
        reportController.fetchPendingReportList();
        reportController.fetchResolvedReportList();
      },
      // calender holiday and leaves
      () async {
        GoRouter.of(context).pushNamed(Routes.attendenceCalender);
        final holidayController = Get.find<HolidayController>();
        leavesController.setLeaveRangesForCalender();
        await holidayController.getHolidays();
        holidayController.getHolidayInDateRange();
      },
      // pell and pelt
      () {
        GoRouter.of(context).pushNamed(Routes.attendencePeltAndPell);
      },
    ];
    return Expanded(
      child: Column(
        // physics: const NeverScrollableScrollPhysics(),
        // controller: tabController,
        children: [
          AttendenceSelectionGridView(
            tab: 'My Activities',
            images: myActivitiesImageUrls,
            onTaps: myActivitiesOnTaps,
            titles: myActivitiesTitles,
          ),
          adjustHieght(20.h),
          // if user have access to management side.. then only show the tab
          if (Get.find<AccessController>().showAttendaceManagementTab.value)
            Obx(() {
              List<void Function()> myTeamActivitiesOnTaps = [
                // team timesheet
                () {
                  Get.find<TeamController>().getTeam();
                  GoRouter.of(context)
                      .pushNamed(Routes.attendenceMsTeamTimeSheet);
                },
                // calender
                () async {
                  GoRouter.of(context).pushNamed(Routes.attendenceMsCalendar);
                  final holidayController = Get.find<HolidayController>();
                  leavesController.setLeaveRangesForCalender(setDateOnly: true);
                  await holidayController.getHolidays();
                  holidayController.getHolidayInDateRange();
                },
                // leave managemnet
                if (accessController.accessToLeaveManagement.value)
                  () {
                    leavesController.leaveReqSearchController.clear();
                    leavesController.selectedDepartment.value = Department();
                    leavesController.selectTab(0);
                    GoRouter.of(context)
                        .pushNamed(Routes.attendenceMSLeaveAndRequests);
                  },
                // pell and pelt
                if (accessController.accessToPellAndPeltManagement.value)
                  () {
                    GoRouter.of(context)
                        .pushNamed(Routes.attendenceMsPeltAndPell);
                    pellAndPeltController.getAvailableMsPellAndPelt();
                  },
                // report managemet
                if (accessController.accessToReportManagement.value)
                  () {
                    GoRouter.of(context).pushNamed(Routes.attendenceReport);
                    reportController.fromTab(true);
                    reportController.selectedPendingDepartment.value =
                        Department();
                    reportController.selectedResolvedDepartment.value =
                        Department();
                    reportController.fetchPendingReportList();
                    reportController.fetchResolvedReportList();
                    reportController.fetchDepartmentReport();
                  },
              ];
              List<String> images = [
                myTeamActivitiesImageUrls[0],
                myTeamActivitiesImageUrls[1]
              ];
              List<String> title = [
                myTeamActivitiesTitles[0],
                myTeamActivitiesTitles[1]
              ];
              if (accessController.accessToLeaveManagement.value) {
                images.add(myTeamActivitiesImageUrls[2]);
                title.add(myTeamActivitiesTitles[2]);
              }
              if (accessController.accessToPellAndPeltManagement.value) {
                images.add(myTeamActivitiesImageUrls[3]);
                title.add(myTeamActivitiesTitles[3]);
              }
              if (accessController.accessToReportManagement.value) {
                images.add(myTeamActivitiesImageUrls[4]);
                title.add(myTeamActivitiesTitles[4]);
              }
              return AttendenceSelectionGridView(
                tab: 'My Team Activities',
                images: images,
                onTaps: myTeamActivitiesOnTaps,
                titles: title,
              );
            }),
        ],
      ),
    );
  }
}
