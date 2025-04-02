import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leave_status_list.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leaves_appbar.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leaves_tab_view.dart';
import 'package:bizkit/module/biz_card/application/presentation/screens/home/widgets/scroll_to_top_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../module_manager/application/controller/internet_controller.dart';
import 'sliver_delegates/leaves_tab_header_delegate.dart';

class AttendenceLeavesScreeen extends StatefulWidget {
  const AttendenceLeavesScreeen({super.key});

  @override
  State<AttendenceLeavesScreeen> createState() =>
      _AttendenceLeavesScreeenState();
}

class _AttendenceLeavesScreeenState extends State<AttendenceLeavesScreeen>
    with TickerProviderStateMixin {
  final LeaveController leaveController = Get.find<LeaveController>();
  late final TabController tabController;
  late ScrollController _scrollController;
  final internetConnectinController = Get.find<InternetConnectionController>();
  @override
  void initState() {
    _scrollController = ScrollController();
    tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: 0,
    );
    leaveController.upcomingOrPast.value = true;
    leaveController.managementSide.value = false;
    leaveController.getUpcomingLeaveRequests();
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            RefreshIndicator(
              onRefresh: () async {
                await leaveController.getLeaveStatus();
                if (tabController.index == 1) {
                  // Past leaves
                  leaveController.upcomingOrPast.value = false;
                  await leaveController.getPastLeaveRequests();
                } else if (tabController.index == 0) {
                  // Upcoming leaves
                  leaveController.upcomingOrPast.value = true;
                  await leaveController.getUpcomingLeaveRequests();
                }
              },
              child: CustomScrollView(
                controller: _scrollController,
                slivers: [
                  /// Leaves AppBar Section
                  SliverAppBar(
                    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                    floating: false,
                    pinned: false,
                    automaticallyImplyLeading: false,
                    flexibleSpace: const AttendenceLeavesAppbar(),
                    expandedHeight: kToolbarHeight,
                  ),

                  /// Leaves Status List Section
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        adjustHieght(10.h),
                        LeaveStatusList(),
                      ],
                    ),
                  ),

                  /// Leaves TabBar Section
                  SliverPersistentHeader(
                    pinned: true,
                    floating: true,
                    delegate:
                        LeavesTabHeaderDelegate(tabController: tabController),
                  ),

                  /// Leaves TabView Section [ Upcoming and Past Leaves ]
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      child: SizedBox(
                        height: MediaQuery.of(context).size.height -
                            kToolbarHeight - // AppBar height
                            kTextTabBarHeight - // Approx height of the tab bar
                            10.h, // Any additional spacing
                        child: LeavesTabView(
                          tabController: tabController,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 10,
              right: 10,
              child: ScrollToTopButton(
                fromAttendence: true,
                scrollController: _scrollController,
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ========== Old code =====
// child: Padding(
//   padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
//   child: RefreshIndicator(
//     onRefresh: () async {
//       leaveController.getLeaveStatus();
//     },
//     child: Column(
//       children: [
//         const AttendenceLeavesAppbar(),
//         adjustHieght(15.h),
//         LeaveStatusList(),
//         adjustHieght(10.h),
//         LeavesTabBar(tabController: tabController),
//         LeavesTabView(tabController: tabController),
//       ],
//     ),
//   ),
// ),
