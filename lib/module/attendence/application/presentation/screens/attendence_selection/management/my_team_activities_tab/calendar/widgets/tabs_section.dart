import 'package:bizkit/module/attendence/application/controller/team/team_controller.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../../../../../utils/constants/colors.dart';

class AttendenceMsCalendarTabsSection extends StatelessWidget {
  final TabController tabController;
  const AttendenceMsCalendarTabsSection(
      {super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45.h,
      decoration: BoxDecoration(
        border: Border.all(
          color: kneon,
        ),
        borderRadius: const BorderRadius.all(
          Radius.circular(23),
        ),
      ),
      child: TabBar(
        onTap: (value) {
          if (value == 2) {
            Get.find<TeamController>().getMyTeam();
          }
        },
        indicatorPadding: const EdgeInsets.all(3),
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        controller: tabController,
        indicator: BoxDecoration(
          color: kneon,
          borderRadius: kBorderRadius20,
        ),
        labelStyle: Theme.of(context).textTheme.bodySmall,
        labelColor: kwhite,
        automaticIndicatorColorAdjustment: true,
        unselectedLabelStyle: Theme.of(context).textTheme.displaySmall,
        tabs: const [
          Tab(
            child: Text(
              'All',
            ),
          ),
          Tab(
            child: Text(
              'Holidays',
            ),
          ),
          Tab(
            child: Text(
              'Leaves',
            ),
          ),
        ],
      ),
    );
  }
}
