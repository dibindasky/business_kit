import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../../../../utils/constants/colors.dart';

class AttedenceMsLeavesAndRequestsTabsSection extends StatelessWidget {
  final TabController tabController;
  const AttedenceMsLeavesAndRequestsTabsSection(
      {super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    final LeaveController leaveController = Get.find<LeaveController>();
    return TabBar(
      controller: tabController,
      overlayColor: WidgetStateProperty.all(knill),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      unselectedLabelColor: kGreyNormal,
      labelColor: kneon,
      labelStyle: Theme.of(context).textTheme.displaySmall,
      dividerColor: kGreyNormal.withOpacity(0.2),
      onTap: (index) {
        if (index == 1) {
          // Past leaves
          leaveController.upcomingOrPast.value = false;
          leaveController.getPastLeaveRequests();
        } else if (index == 0) {
          // Upcoming leaves
          leaveController.upcomingOrPast.value = true;
          leaveController.getUpcomingLeaveRequests();
        }
      },
      tabs: const [
        Tab(
          child: Text(
            'Upcoming ',
          ),
        ),
        Tab(
          child: Text(
            'Past Requests',
          ),
        ),
      ],
    );
  }
}
