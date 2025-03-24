import 'package:bizkit/module/attendence/application/controller/rule/rules_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/rules/widgets/rule_card.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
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
                rules.isEmpty && rulesController.ruleLoading.value
                    ? Expanded(
                        child: Column(
                          children: [
                            Padding(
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
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(15),
                                child: ShimmerLoader(
                                    scrollDirection: Axis.vertical,
                                    itemCount: 5,
                                    height: 80,
                                    width: double.infinity,
                                    seprator: kHeight10),
                              ),
                            )
                          ],
                        ),
                      )
                    : rules.isEmpty
                        ? ErrorRefreshIndicator(
                            refreshOrTryAgain: rulesController.ruleError.value,
                            onRefresh: () {
                              if (rulesController.ruleError.value) {
                                rulesController.fetchRules();
                              }
                            },
                            errorMessage: rulesController.ruleError.value
                                ? 'Try Again'
                                : 'There are no rules to display at the moment.',
                            image: emptyNodata2,
                            shrinkWrap: true,
                          )
                        : Expanded(
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14),
                                  child: Theme(
                                    data: Theme.of(context).copyWith(
                                      tabBarTheme: const TabBarTheme(
                                        indicatorSize:
                                            TabBarIndicatorSize.label,
                                        unselectedLabelColor: Colors.black,
                                        indicatorColor: knill,
                                        labelColor: kwhite,
                                        labelPadding:
                                            EdgeInsets.only(right: 20),
                                        dividerColor: knill,
                                      ),
                                    ),
                                    child: Builder(builder: (context) {
                                      final TabController tabController =
                                          DefaultTabController.of(context);
                                      if (rules.length > 1) {
                                        return TabBar(
                                          isScrollable: true,
                                          tabAlignment: TabAlignment.start,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10),
                                          indicator: BoxDecoration(
                                            color: kblack,
                                            borderRadius:
                                                BorderRadius.circular(15),
                                          ),
                                          tabs: List.generate(
                                            rules.length,
                                            (index) {
                                              return StatefulBuilder(
                                                  builder: (context, setState) {
                                                tabController.addListener(() {
                                                  setState(() {});
                                                });
                                                final isSelected =
                                                    tabController.index ==
                                                        index;
                                                return Container(
                                                  height: 30,
                                                  decoration: BoxDecoration(
                                                    border: isSelected
                                                        ? null
                                                        : Border.all(
                                                            color: Colors.grey),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            15),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            left: 10,
                                                            right: 10),
                                                    child: Tab(
                                                      text: rules[index]
                                                              .category ??
                                                          '',
                                                    ),
                                                  ),
                                                );
                                              });
                                            },
                                          ),
                                        );
                                      } else {
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            adjustWidth(10),
                                            Text(
                                                (rules.isEmpty)
                                                    ? ''
                                                    : rules.first.category ??
                                                        '',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displayMedium),
                                          ],
                                        );
                                      }
                                    }),
                                  ),
                                ),
                                kHeight10,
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
              ],
            ),
          ),
        ),
      );
    });
  }
}
