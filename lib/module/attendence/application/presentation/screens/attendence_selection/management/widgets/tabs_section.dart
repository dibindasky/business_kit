import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TabsSection extends StatelessWidget {
  final TabController tabController;
  const TabsSection({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      child: Container(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(
            Radius.circular(5),
          ),
        ),
        // width: 320.w,
        height: 43.h,
        child: TabBar(
          automaticIndicatorColorAdjustment: true,
          dividerColor: knill,
          indicatorSize: TabBarIndicatorSize.tab,
          controller: tabController,
          labelStyle: Theme.of(context).textTheme.bodySmall?.copyWith(),
          indicator: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            // gradient: neonNewLinearGradient,
            borderRadius: const BorderRadius.all(
              Radius.circular(5),
            ),
          ),
          tabs: const [
            Text(
              'My Activities',
            ),
            Text(
              'My Team Activities',
            ),
          ],
        ),
      ),
    );
  }
}
