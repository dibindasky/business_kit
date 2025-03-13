import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/controller/holiday/holiday_controller.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/application/controller/report/report_controller.dart';
import 'package:bizkit/module/attendence/application/controller/rule/rules_controller.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/department_report_model/department.dart';
import 'package:bizkit/module/module_manager/application/controller/access/access_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../utils/constants/constant.dart';
import '../../user/widgets/attendence_grid_view.dart';

class GridViewSection extends StatelessWidget {
  final TabController tabController;
  const GridViewSection({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    final reportController = Get.find<ReportController>();
    final leavesController = Get.find<LeaveController>();
    final holidaysController = Get.find<HolidayController>();
    final pellAndPeltController = Get.find<PeltAndPellController>();
    final rulesController = Get.find<RulesController>();
    final accessController = Get.find<AccessController>();

    List<void Function()> myTeamActivitiesOnTaps = [
      // team timesheet
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceMsTeamTimeSheet);
      },
      // leave managemnet
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceMSLeaveAndRequests);
        leavesController.leaveReqSearchController.clear();
      },
      // calender
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceMsCalendar);
      },
      // pell and pelt
      // if (accessController.accessToPellAndPeltManagement.value)
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceMsPeltAndPell);
      },
      // report managemet
      // if (accessController.accessToReportManagement.value)
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceReport);
        reportController.fromTab(true);
        reportController.selectedPendingDepartment.value = Department();
        reportController.selectedResolvedDepartment.value = Department();
        reportController.fetchPendingReportList();
        reportController.fetchResolvedReportList();
        reportController.fetchDepartmentReport();
      },
    ];
    // List<String> images = [myActivitiesImageUrls[0], myActivitiesImageUrls[1]];
    // List<String> title = [myActivitiesTitles[0], myActivitiesImageUrls[1]];
    // if (accessController.accessToLeaveManagement.value) {
    //   images.add(myActivitiesImageUrls[2]);
    //   title.add(myActivitiesTitles[2]);
    // }
    // if (accessController.accessToPellAndPeltManagement.value) {
    //   images.add(myActivitiesImageUrls[3]);
    //   title.add(myActivitiesTitles[3]);
    // }
    // if (accessController.accessToReportManagement.value) {
    //   images.add(myActivitiesImageUrls[4]);
    //   title.add(myActivitiesTitles[4]);
    // }

    List<void Function()> myActivitiesOnTaps = [
      // my attendance time sheet
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceTimeSheet);
      },
      // leave managemnet
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceLeaves);
        leavesController.getLeaveStatus();
        holidaysController.getHolidays();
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
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceCalender);
      },
      // pell and pelt
      () {
        GoRouter.of(context).pushNamed(Routes.attendencePeltAndPell);
      },
    ];
    return Expanded(
      child: TabBarView(
        physics: const NeverScrollableScrollPhysics(),
        controller: tabController,
        children: [
          AttendenceSelectionGridView(
            images: myActivitiesImageUrls,
            onTaps: myActivitiesOnTaps,
            titles: myActivitiesTitles,
          ),
          // if user have access to management side.. then only show the tab
          if (Get.find<AccessController>().showAttendaceManagementTab.value)
            AttendenceSelectionGridView(
              images: myActivitiesImageUrls,
              onTaps: myActivitiesOnTaps,
              titles: myActivitiesTitles,
            ),
            // if user have access to management side.. then only show the tab
            if (!accessController.showAttendaceManagementTab.value)
              accessController.accessCheckingLoading.value
                  ? kempty
                  : Obx(() {
                      List<void Function()> myTeamActivitiesOnTaps = [
                        // team timesheet
                        () {
                          GoRouter.of(context)
                              .pushNamed(Routes.attendenceMsTeamTimeSheet);
                        },
                        // calender
                        () {
                          GoRouter.of(context)
                              .pushNamed(Routes.attendenceMsCalendar);
                        },
                        // leave managemnet
                        if (accessController.accessToLeaveManagement.value)
                          () {
                            GoRouter.of(context)
                                .pushNamed(Routes.attendenceMSLeaveAndRequests);
                            leavesController.leaveReqSearchController.clear();
                          },
                        // pell and pelt
                        if (accessController
                            .accessToPellAndPeltManagement.value)
                          () {
                            GoRouter.of(context)
                                .pushNamed(Routes.attendenceMsPeltAndPell);
                          },
                        // report managemet
                        if (accessController.accessToReportManagement.value)
                          () {
                            GoRouter.of(context)
                                .pushNamed(Routes.attendenceReport);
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
                      if (accessController
                          .accessToPellAndPeltManagement.value) {
                        images.add(myTeamActivitiesImageUrls[3]);
                        title.add(myTeamActivitiesTitles[3]);
                      }
                      if (accessController.accessToReportManagement.value) {
                        images.add(myTeamActivitiesImageUrls[4]);
                        title.add(myTeamActivitiesTitles[4]);
                      }
                      return AttendenceSelectionGridView(
                        images: images,
                        onTaps: myTeamActivitiesOnTaps,
                        titles: title,
                      );
                    }),
          ],
        ),
      );
    });
  }
}
