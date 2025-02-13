import 'dart:developer';

import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leave_status_list.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leaves_appbar.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leaves_tab_bar.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leaves_tab_view.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_filter_model/leaves_filter_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../../../utils/constants/colors.dart';

class AttendenceLeavesScreeen extends StatefulWidget {
  const AttendenceLeavesScreeen({super.key});

  @override
  State<AttendenceLeavesScreeen> createState() =>
      _AttendenceLeavesScreeenState();
}

class _AttendenceLeavesScreeenState extends State<AttendenceLeavesScreeen>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    final LeaveController leaveController = Get.find<LeaveController>();
    TabController tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: 0,
    );
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      leaveController.upcomingOrPast.value = true;
      leaveController.managementSide.value = false;
      leaveController.getUpcomingLeaveRequests(
        leavesFilter: LeavesFilterModel(
          fromDate: leaveController.filterFromDate.value,
          toDate: leaveController.filterToDate.value,
        ),
      );
    });
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          child: RefreshIndicator(
            onRefresh: () async {
              leaveController.getLeaveStatus();
            },
            child: Column(
              children: [
                const AttendenceLeavesAppbar(),
                adjustHieght(15.h),
                LeaveStatusList(),
                adjustHieght(10.h),
                LeavesTabBar(tabController: tabController),
                LeavesTabView(tabController: tabController),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
