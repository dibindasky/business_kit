import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/rule/rules_controller.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:get/get.dart';

class CategoryButtons extends StatelessWidget {
  const CategoryButtons({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final rulesController = Get.find<RulesController>();
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children:
              //  [
              List.generate(
            (rulesController.rule.value.rules?.length ?? 0),
            (index) => _buildCategoryButton(
                rulesController.rule.value.rules?[index].category ?? '',
                neonNewLinearGradient,
                context, () {
              
            }),
          )
          ),
    );
  }

  Widget _buildCategoryButton(String text, Gradient gradient,
      BuildContext context, VoidCallback onTapAction) {
    return GestureDetector(
      onTap: onTapAction,
      child: FadeIn(
        animate: true,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: kBorderRadius10,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ),
      ),
    );
  }
}
