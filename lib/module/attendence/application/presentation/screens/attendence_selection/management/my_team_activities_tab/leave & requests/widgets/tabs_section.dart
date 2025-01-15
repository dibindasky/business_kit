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
        width: 320.w,
        height: 40.h,
        child: TabBar(
          indicatorSize: TabBarIndicatorSize.tab,
          controller: tabController,
          dividerColor: knill,
          // indicatorColor: neonShade,

          unselectedLabelColor: kgrey,

          labelStyle:
              Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 12),
          unselectedLabelStyle:
              Theme.of(context).textTheme.displaySmall?.copyWith(fontSize: 12),
          indicator: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            // gradient: neonNewLinearGradient,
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
