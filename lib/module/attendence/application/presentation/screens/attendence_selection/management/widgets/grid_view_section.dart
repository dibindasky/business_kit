import 'package:bizkit/core/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../utils/constants/constant.dart';
import '../../user/widgets/attendence_grid_view.dart';

class GridViewSection extends StatelessWidget {
  final TabController tabController;
  const GridViewSection({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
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
        // GoRouter.of(context).pushNamed(Routes.attendenceTimeSheet);
      },
      () {
        // GoRouter.of(context).pushNamed(Routes.attendenceLeaves);
      },
      () {
        // GoRouter.of(context).pushNamed(Routes.attendenceRules);
      },
      () {
        // GoRouter.of(context).pushNamed(Routes.attendenceReport);
      },
      () {
        // GoRouter.of(context).pushNamed(Routes.attendenceCalender);
      },
      () {
        // GoRouter.of(context).pushNamed(Routes.attendencePeltAndPell);
      },
    ];
    return Expanded(
      child: TabBarView(
        // physics: const NeverScrollableScrollPhysics(),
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
