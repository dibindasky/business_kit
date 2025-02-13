import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_filter_model/leaves_filter_model.dart';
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
            gradient: neonNewLinearGradient,
            borderRadius: kBorderRadius20,
          ),
          labelStyle: Theme.of(context).textTheme.bodySmall,
          unselectedLabelStyle: Theme.of(context).textTheme.displaySmall,
          labelColor: kwhite,
          onTap: (index) {
            DateTime today = DateTime.now();
            DateTime yesterday = today.subtract(const Duration(days: 1));

            if (index == 1) {
              // Past leaves
              leaveController.upcomingOrPast.value = false;
              leaveController.filterFromDate.value = "${today.year}-01-01";
              leaveController.filterToDate.value =
                  "${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')}";
              leaveController.getPastLeaveRequests(
                leavesFilter: LeavesFilterModel(
                  viewAll: true,
                  filterBy: 'pending',
                  fromDate: leaveController.filterFromDate.value,
                  toDate: leaveController.filterToDate.value,
                ),
              );
            } else if (index == 0) {
              // Upcoming leaves
              leaveController.upcomingOrPast.value = true;
              leaveController.filterFromDate.value =
                  "${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";
              leaveController.filterToDate.value = "${today.year}-12-31";
              leaveController.getUpcomingLeaveRequests(
                leavesFilter: LeavesFilterModel(
                  viewAll: true,
                  filterBy: 'pending',
                  fromDate: leaveController.filterFromDate.value,
                  toDate: leaveController.filterToDate.value,
                ),
              );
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
