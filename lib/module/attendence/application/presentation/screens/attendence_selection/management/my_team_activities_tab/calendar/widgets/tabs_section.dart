import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
        indicatorPadding: const EdgeInsets.all(3),
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        controller: tabController,
        indicator: BoxDecoration(
          gradient: neonNewLinearGradient,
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
