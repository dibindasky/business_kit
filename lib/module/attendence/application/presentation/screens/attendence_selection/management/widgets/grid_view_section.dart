import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/application/controller/report/report_controller.dart';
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
    final reportController=Get.find<ReportController>();
    final pellAndPeltController=Get.find<PeltAndPellController>();
    List<void Function()> myTeamActivitiesOnTaps = [
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceMsTeamTimeSheet);
      },
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceMSLeaveAndRequests);
      },
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceMsCalendar);
      },
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceMsPeltAndPell);
      },
    ];

    List<void Function()> myActivitiesOnTaps = [
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceTimeSheet);
      },
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceLeaves);
      },
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceRules);
      },
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceReport);
        reportController.fetchPendingReportList();
        reportController.fetchResolvedReportList();
      },
      () {
        GoRouter.of(context).pushNamed(Routes.attendenceCalender);
      },
      () {
        GoRouter.of(context).pushNamed(Routes.attendencePeltAndPell);
        pellAndPeltController.fetchPendingPellAndPelReq('pending');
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
          AttendenceSelectionGridView(
            images: myTeamActivitiesImageUrls,
            onTaps: myTeamActivitiesOnTaps,
            titles: myTeamActivitiesTitles,
          ),
        ],
      ),
    );
  }
}
