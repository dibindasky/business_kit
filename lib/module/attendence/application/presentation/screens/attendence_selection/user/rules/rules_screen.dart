import 'package:bizkit/module/attendence/application/controller/rule/rules_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/rules/widgets/rule_card.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:bizkit/utils/widgets/popup_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AttendenceRulesScreen extends StatelessWidget {
  const AttendenceRulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final rulesController = Get.find<RulesController>();
    return Obx(() {
      final rules = rulesController.rule.value.rules ?? [];
      return DefaultTabController(
        length: rulesController.rule.value.rules?.length ?? 0,
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                const PopupBackButton(
                  title: 'Rules',
                ),
                
                Expanded(
                  child: Column(
                    children: [
                      rules.isEmpty && rulesController.ruleLoading.value
                          ? Padding(
                              padding: const EdgeInsets.all(15),
                              child: SizedBox(
                                height: 30,
                                child: ShimmerLoader(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: 10,
                                    height: 20,
                                    width: 90,
                                    seprator: kWidth10),
                              ),
                            )
                          : Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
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
                                child: TabBar(
                                  isScrollable: true,
                                  tabAlignment: TabAlignment.start,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  tabs: List.generate(
                                    rules.length,
                                    (index) =>
                                        Tab(text: rules[index].category ?? ''),
                                  ),
                                ),
                              ),
                            ),
                      rules.isEmpty && rulesController.ruleLoading.value
                          ? Builder(builder: (context) {
                              return Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(15),
                                  child: ShimmerLoader(
                                      scrollDirection: Axis.vertical,
                                      itemCount: 5,
                                      height: 80,
                                      width: double.infinity,
                                      seprator: kHeight10),
                                ),
                              );
                            })
                          : Expanded(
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
              ],
            ),
          ),
        ),
      );
    });
  }
}
