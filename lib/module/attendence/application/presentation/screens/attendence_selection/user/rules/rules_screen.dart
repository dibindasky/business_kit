import 'package:bizkit/module/attendence/application/controller/rule/rules_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/rules/widgets/category_buttons.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/rules/widgets/rule_card.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/widgets/popup_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AttendenceRulesScreen extends StatelessWidget {
  const AttendenceRulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final rulesController = Get.find<RulesController>();
    return  Obx(() {
      final rules = rulesController.rule.value.rules ?? [];
      return DefaultTabController(
      length: rulesController.rule.value.rules?.length ?? 0,
      child: Scaffold(
        body: SafeArea(
              child: rules.isEmpty && rulesController.ruleLoading.value &&
                      rulesController.ruleLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : Column(
                      children: [
                        const PopupBackButton(
                          title: 'Rules',
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Theme(
                            data: Theme.of(context).copyWith(
                              tabBarTheme: const TabBarTheme(
                                indicatorSize: TabBarIndicatorSize.label,
                                indicatorColor: Colors.transparent,
                                labelPadding: EdgeInsets.only(right: 20),
                                dividerColor: Colors
                                    .transparent, // This removes the divider line
                              ),
                            ),
                            child:  TabBar(
                                  isScrollable: true,
                                  tabAlignment: TabAlignment.start,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  tabs: List.generate(
                                   rules.length,
                                    (index) => Tab(
                                        text:  rules[index].category ?? ''),
                                  ),
                                ),
                          ),
                        ),
                        Expanded(
                          child: TabBarView(
                            children: List.generate(
                              rules.length,
                              (index) => RuleList(categoryIndex: index),
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
      ),
    );
    });
  }
}
