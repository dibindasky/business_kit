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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5.0),
      child: Container(
        height: 40.h,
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
            color: kneon,
            borderRadius: kBorderRadius20,
          ),
          labelStyle: Theme.of(context).textTheme.displaySmall,
          labelColor: kwhite,
          automaticIndicatorColorAdjustment: true,
          unselectedLabelStyle: Theme.of(context).textTheme.displaySmall,
          tabs: [
            Tab(
              child: Text(
                'All',
                style: Theme.of(context).textTheme.displaySmall,
              ),
            ),
            Tab(
              child: Text(
                'Holidays',
                style: Theme.of(context).textTheme.displaySmall,
              ),
            ),
            Tab(
              child: Text(
                'Leaves',
                style: Theme.of(context).textTheme.displaySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
