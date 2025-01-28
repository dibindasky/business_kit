import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';

class TabsSection extends StatelessWidget {
  final TabController tabController;
  const TabsSection({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    // return Card(
    //   elevation: 0,
    //   child: Container(
    //     decoration: const BoxDecoration(
    //       borderRadius: BorderRadius.all(
    //         Radius.circular(5),
    //       ),
    //     ),
    //     // width: 320.w,
    //     height: 43.h,
    //     child: TabBar(
    //       automaticIndicatorColorAdjustment: true,
    //       dividerColor: knill,
    //       indicatorSize: TabBarIndicatorSize.tab,
    //       controller: tabController,
    //       labelStyle: Theme.of(context).textTheme.bodySmall?.copyWith(),
    //       indicator: BoxDecoration(
    //         color: Theme.of(context).colorScheme.primary,
    //         gradient: neonNewLinearGradient,
    //         borderRadius: const BorderRadius.all(
    //           Radius.circular(5),
    //         ),
    //       ),
    //       tabs: const [
    //         Text(
    //           'My Activities',
    //         ),
    //         Text(
    //           'My Team Activities',
    //         ),
    //       ],
    //     ),
    //   ),
    // );
    return Container(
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
        unselectedLabelStyle: Theme.of(context).textTheme.displaySmall,
        tabs: const [
          Tab(
            child: Text(
              'My Activities',
            ),
          ),
          Tab(
            child: Text(
              'My Team Activities',
            ),
          ),
        ],
      ),
    );
  }
}
