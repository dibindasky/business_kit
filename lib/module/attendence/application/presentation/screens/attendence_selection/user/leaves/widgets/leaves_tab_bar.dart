import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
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
              color: kneon,
              // gradient: neonNewLinearGradient,
              borderRadius: kBorderRadius20,
            ),
            // labelStyle: Theme.of(context)
            //     .textTheme
            //     .bodySmall
            //     ?.copyWith(fontSize: 13.sp),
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
            unselectedLabelColor: kGreyNormal,
            labelStyle: Theme.of(context).textTheme.displaySmall,
            labelColor: kwhite,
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
