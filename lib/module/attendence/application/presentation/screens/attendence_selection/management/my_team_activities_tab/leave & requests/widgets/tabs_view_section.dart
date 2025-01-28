import 'package:animate_do/animate_do.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';

import 'upcoming_leaves_card.dart';

class AttedenceMsLeavesAndRequestsTabsViewsSection extends StatelessWidget {
  final TabController tabController;
  const AttedenceMsLeavesAndRequestsTabsViewsSection(
      {super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TabBarView(
        physics: const NeverScrollableScrollPhysics(),
        controller: tabController,
        children: [
          ListView.builder(
            itemCount: 10,
            itemBuilder: (context, index) {
              return FadeInLeft(
                animate: true,
                child: const UpcomingLeavesCard(
                  imageUrl: userProfileDummy,
                  appliedDays: '09',
                  date: 'June 15th 2024 - June 25th 2024',
                  employeeName: 'Jane Cooper',
                  lastLeave: 'Jan 1st 2024',
                  leaveBalance: '15',
                  reason: 'Travelling to hometown after a long time',
                ),
              );
            },
          ),
          ListView.builder(
            itemCount: 10,
            itemBuilder: (context, inx) {
              return FadeInRight(
                animate: true,
                child: const UpcomingLeavesCard(
                  imageUrl: userProfileDummy,
                  appliedDays: '03',
                  date: 'June 15th 2024 - June 25th 2024',
                  employeeName: 'Jane Cooper',
                  lastLeave: 'Jan 1st 2024',
                  leaveBalance: '15',
                  reason: 'Travelling to hometown after a long time',
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
