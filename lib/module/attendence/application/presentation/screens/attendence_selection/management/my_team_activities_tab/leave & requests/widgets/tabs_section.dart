import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';

import '../../../../../../../../../../utils/constants/colors.dart';

class AttedenceMsLeavesAndRequestsTabsSection extends StatelessWidget {
  final TabController tabController;
  const AttedenceMsLeavesAndRequestsTabsSection(
      {super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0.0, vertical: 5),
      child: Container(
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
          labelColor: kwhite,
          tabs: const [
            Tab(
              child: Text(
                'Upcoming',
              ),
            ),
            Tab(
              child: Text(
                'Past requests',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
