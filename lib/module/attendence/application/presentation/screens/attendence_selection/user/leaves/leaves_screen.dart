import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leaves_appbar.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leaves_tab_bar.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leaves_tab_view.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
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
    );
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

class LeaveStatusList extends StatelessWidget {
  final LeaveController leaveController = Get.find<LeaveController>();

  LeaveStatusList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (leaveController.isFetchingLeaveStatus.value) {
        return ShimmerLoader(
          itemCount: 3,
          height: 80.h,
          width: double.infinity,
          seprator: kHeight10,
        );
      }

      final leaveStats = leaveController.leaveStatus.value;
      final leaveKeys = leaveController.leaveTypes;

      return ListView.separated(
        separatorBuilder: (context, index) => kHeight10,
        shrinkWrap: true,
        // physics: const NeverScrollableScrollPhysics(),
        itemCount: leaveKeys.length,
        itemBuilder: (context, index) {
          final key = leaveKeys[index];

          final leaveData = leaveStats.toJson()[key];
          final taken = leaveData?.taken ?? 0;
          final available = leaveData?.available ?? 0;

          return _buildLeaveCard(key, taken, available, context);
        },
      );
    });
  }

  Widget _buildLeaveCard(
      String leaveType, int taken, int available, BuildContext context) {
    final total = taken + available;
    final progress = total > 0 ? taken / total : 0.0;

    return Card(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
            gradient: neonNewLinearGradient, borderRadius: kBorderRadius10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${leaveType.capitalizeFirst} Leave',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 14.sp,
                      ),
                ),
                const Icon(
                  Icons.event,
                  color: kwhite,
                )
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Text(
                  ' Taken : ',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                TweenAnimationBuilder<int>(
                  tween: IntTween(begin: 0, end: 0),
                  duration: const Duration(seconds: 1),
                  builder: (context, value, child) {
                    return Text(
                      '$value',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 13, overflow: TextOverflow.ellipsis),
                    );
                  },
                ),
                Text(
                  ' | Available : ',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                TweenAnimationBuilder<int>(
                  tween: IntTween(begin: 0, end: available),
                  duration: const Duration(seconds: 1),
                  builder: (context, value, child) {
                    return Text(
                      '$value',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 13, overflow: TextOverflow.ellipsis),
                    );
                  },
                )
              ],
            ),
            SizedBox(height: 8.h),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: kGreyNormal.withOpacity(0.5),
              valueColor: const AlwaysStoppedAnimation<Color>(kwhite),
              minHeight: 5.h,
              borderRadius: BorderRadius.circular(2.5.r),
            ),
          ],
        ),
      ),
    );
  }
}
