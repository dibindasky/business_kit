import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/utils/constants/constant.dart';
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0.0, vertical: 5),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: kneon,
          ),
          borderRadius: const BorderRadius.all(
            Radius.circular(23),
          ),
        ),
        child: TabBar(
          indicatorPadding: const EdgeInsets.all(3),
          dividerColor: Colors.transparent,
          indicatorSize: TabBarIndicatorSize.tab,
          controller: tabController,
          indicator: BoxDecoration(
            // gradient: neonNewLinearGradient,
            color: kneon,
            borderRadius: kBorderRadius20,
          ),
          unselectedLabelColor: kGreyNormal,
          labelStyle: Theme.of(context).textTheme.displaySmall,
          labelColor: kwhite,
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
                'Past requests',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
