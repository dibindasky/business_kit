import 'package:bizkit/module/attendence/application/controller/report/report_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TabsSection extends StatelessWidget {
  final TabController tabController;
  const TabsSection({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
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
        onTap: (value) {
          Get.find<ReportController>().fromTab(value == 1);
        },
        indicatorPadding: const EdgeInsets.all(3),
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        controller: tabController,
        indicator: BoxDecoration(
          color: kneon,
          borderRadius: kBorderRadius20,
        ),
        unselectedLabelColor: kGreyNormal,
        labelStyle: Theme.of(context).textTheme.displaySmall,
        labelColor: kwhite,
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
