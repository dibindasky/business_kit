import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_filter_model/leaves_filter_model.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LeavesTabBar extends StatelessWidget {
  const LeavesTabBar({
    super.key,
    required this.tabController,
  });

  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    final LeaveController leaveController = Get.find<LeaveController>();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 5),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: kneon,
          ),
          borderRadius: const BorderRadius.all(
            Radius.circular(23),
          ),
        ),
        child: FadeIn(
          animate: true,
          child: TabBar(
            indicatorPadding: const EdgeInsets.all(3),
            dividerColor: Colors.transparent,
            indicatorSize: TabBarIndicatorSize.tab,
            controller: tabController,
            indicator: BoxDecoration(
              // color: kneon,
              gradient: neonNewLinearGradient,
              borderRadius: kBorderRadius20,
            ),
            labelStyle: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(fontSize: 13.sp),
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
                    fromDate: leaveController.filterFromDate.value,
                    toDate: leaveController.filterToDate.value,
                  ),
                );
              }
            },
            unselectedLabelStyle: Theme.of(context).textTheme.displaySmall,
            tabs: const [
              Tab(
                child: Text(
                  'Upcoming',
                ),
              ),
              Tab(
                child: Text(
                  'Past',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
