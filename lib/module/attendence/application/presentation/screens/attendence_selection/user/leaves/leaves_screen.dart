import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leaves_appbar.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leaves_tab_bar.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leaves_tab_view.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../utils/constants/colors.dart';
import 'widgets/leaves_status_grid_view.dart';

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
    TabController tabController = TabController(
      length: 2,
      vsync: this,
    );
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          child: RefreshIndicator(
            onRefresh: () async {},
            child: Column(
              children: [
                const AttendenceLeavesAppbar(),
                adjustHieght(15.h),
                const AttendenceLeavesGridView(
                    subtitles: leavesGridSubTitles, titles: leavesGridTitles),
                adjustHieght(20.h),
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
