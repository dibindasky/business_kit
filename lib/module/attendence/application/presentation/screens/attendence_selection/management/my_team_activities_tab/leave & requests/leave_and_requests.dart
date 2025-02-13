import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/management/my_team_activities_tab/leave%20&%20requests/widgets/appbar.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/management/my_team_activities_tab/leave%20&%20requests/widgets/search_bar.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/management/my_team_activities_tab/leave%20&%20requests/widgets/tabs_section.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/management/my_team_activities_tab/leave%20&%20requests/widgets/tabs_view_section.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_filter_model/leaves_filter_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../../../../utils/constants/colors.dart';

class AttendenceMSLeaveAndRequestsScreen extends StatefulWidget {
  const AttendenceMSLeaveAndRequestsScreen({super.key});

  @override
  State<AttendenceMSLeaveAndRequestsScreen> createState() =>
      _AttendenceMSLeaveAndRequestsScreenState();
}

class _AttendenceMSLeaveAndRequestsScreenState
    extends State<AttendenceMSLeaveAndRequestsScreen>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    final LeaveController leaveController = Get.find<LeaveController>();
    TabController tabController = TabController(
      length: 2,
      vsync: this,
    );
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      leaveController.upcomingOrPast.value = true;
      leaveController.managementSide.value = true;
      leaveController.getUpcomingLeaveRequests(
        leavesFilter: LeavesFilterModel(
          viewAll: true,
          filterBy: 'pending',
          fromDate: leaveController.filterFromDate.value,
          toDate: leaveController.filterToDate.value,
        ),
      );
    });
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 5),
          child: Column(
            children: [
              const AttendenceMsLeavesAppbar(title: 'Leaves Requests'),
              adjustHieght(15.h),
              const AttendenceMsLeaveRequestsSearchBar(),
              adjustHieght(10.h),
              AttedenceMsLeavesAndRequestsTabsSection(
                tabController: tabController,
              ),
              adjustHieght(5.h),
              AttedenceMsLeavesAndRequestsTabsViewsSection(
                tabController: tabController,
              )
            ],
          ),
        ),
      ),
    );
  }
}
