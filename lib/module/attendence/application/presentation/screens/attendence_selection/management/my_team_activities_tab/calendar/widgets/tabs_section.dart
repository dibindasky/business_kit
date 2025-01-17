import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../../../utils/constants/colors.dart';

class AttendenceMsCalendarTabsSection extends StatelessWidget {
  final TabController tabController;
  const AttendenceMsCalendarTabsSection(
      {super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      child: SizedBox(
        width: 320.w,
        height: 45.h,
        child: TabBar(
          indicatorSize: TabBarIndicatorSize.tab,
          controller: tabController,
          dividerColor: knill,
          indicatorColor: neonShade,
          labelColor: kblack,
          unselectedLabelColor: kgrey,
          labelStyle: Theme.of(context)
              .textTheme
              .displayMedium
              ?.copyWith(fontSize: 12.sp),
          unselectedLabelStyle: Theme.of(context).textTheme.displaySmall,
          indicator: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: const BorderRadius.all(
              Radius.circular(8),
            ),
          ),
          tabs: const [
            Text(
              'All',
            ),
            Text(
              'Holidays',
            ),
            Text(
              'Leaves',
            ),
          ],
        ),
      ),
    );
  }
}
