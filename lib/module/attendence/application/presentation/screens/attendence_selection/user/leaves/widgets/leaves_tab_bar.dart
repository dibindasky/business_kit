import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LeavesTabBar extends StatelessWidget {
  const LeavesTabBar({
    super.key,
    required this.tabController,
  });

  final TabController tabController;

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
          labelColor: kwhite,
          unselectedLabelColor: kblack,
          labelStyle: Theme.of(context).textTheme.displaySmall,
          unselectedLabelStyle: Theme.of(context).textTheme.displaySmall,
          indicator: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: const BorderRadius.all(
              Radius.circular(8),
            ),
          ),
          tabs: const [
            Text('Upcoming'),
            Text('Past'),
          ],
        ),
      ),
    );
  }
}
