import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../../../utils/constants/colors.dart';

class AttedenceMsLeavesAndRequestsTabsSection extends StatelessWidget {
  final TabController tabController;
  const AttedenceMsLeavesAndRequestsTabsSection(
      {super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      child: SizedBox(
        width: double.infinity,
        height: 40.h,
        child: TabBar(
          indicatorSize: TabBarIndicatorSize.tab,
          controller: tabController,
          dividerColor: knill,
          // indicatorColor: neonShade,
          labelColor: kwhite,
          unselectedLabelColor: kgrey,
          labelStyle: Theme.of(context)
              .textTheme
              .displaySmall
              ?.copyWith(fontSize: 13.sp),
          unselectedLabelStyle: Theme.of(context).textTheme.displaySmall,
          indicator: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            gradient: neonNewLinearGradient,
            borderRadius: const BorderRadius.all(
              Radius.circular(8),
            ),
          ),
          tabs: const [
            Text(
              'Upcoming',
            ),
            Text(
              'Past requests',
            ),
          ],
        ),
      ),
    );
  }
}
