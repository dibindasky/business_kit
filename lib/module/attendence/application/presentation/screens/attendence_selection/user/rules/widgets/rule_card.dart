import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/rule/rules_controller.dart';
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
          child: Card(
            elevation: 0,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Rule No. ${index + 1}',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontSize: 13.sp,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rulesController
                            .rule.value.rules?[categoryIndex].rules?[index] ??
                        '',
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
