import 'package:animate_do/animate_do.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 5),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: kneon,
          ),
          borderRadius: const BorderRadius.all(
            Radius.circular(23),
          ),
        ),
        child: FadeIn(
          animate: true,
          child: TabBar(
            indicatorPadding: const EdgeInsets.all(3),
            dividerColor: Colors.transparent,
            indicatorSize: TabBarIndicatorSize.tab,
            controller: tabController,
            indicator: BoxDecoration(
              // color: kneon,
              gradient: neonNewLinearGradient,
              borderRadius: kBorderRadius20,
            ),
            labelStyle: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(fontSize: 13.sp),
            unselectedLabelStyle: Theme.of(context).textTheme.displaySmall,
            tabs: const [
              Tab(
                child: Text(
                  'Upcoming',
                ),
              ),
              Tab(
                child: Text(
                  'Past',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
