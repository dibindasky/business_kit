import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leaves_tab_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LeavesTabHeaderDelegate extends SliverPersistentHeaderDelegate {
  LeavesTabHeaderDelegate({required this.tabController});
  final TabController tabController;
  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      height: maxExtent,
      color: Theme.of(context).scaffoldBackgroundColor,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
      child: LeavesTabBar(
        tabController: tabController,
      ),
    );
  }

  @override
  double get maxExtent => 70.h;

  @override
  double get minExtent => 65.h;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return true; // Changed to true to ensure proper rebuilding
  }
}
