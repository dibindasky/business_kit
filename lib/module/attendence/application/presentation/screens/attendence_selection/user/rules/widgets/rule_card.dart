import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/rule/rules_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class RuleList extends StatelessWidget {
  final int categoryIndex;

  const RuleList({Key? key, required this.categoryIndex}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final rulesController = Get.find<RulesController>();

    return ListView.builder(
      itemCount:
          rulesController.rule.value.rules?[categoryIndex].rules?.length ?? 0,
      itemBuilder: (context, index) {
        return FadeIn(
          animate: true,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: Text(
                    'Rule No. ${index + 1}',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          color: kneon,
                          fontSize: 13.sp,
                        ),
                  ),
                ),
                const SizedBox(height: 2),
                SizedBox(
                  width: double.infinity,
                  child: Card(
                    elevation: 0,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            rulesController.rule.value.rules?[categoryIndex]
                                    .rules?[index] ??
                                '',
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
