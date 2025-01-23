import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/rules/widgets/category_buttons.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/rules/widgets/rule_card.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AttendenceRulesScreen extends StatelessWidget {
  const AttendenceRulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          child: RefreshIndicator(
            onRefresh: () async {},
            child: Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        GoRouter.of(context).pop(context);
                      },
                      child: CircleAvatar(
                        backgroundColor:
                            Theme.of(context).colorScheme.onPrimary,
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          size: 18.sp,
                          color: Theme.of(context).colorScheme.onTertiary,
                        ),
                      ),
                    ),
                    adjustWidth(20.w),
                    Text(
                      'Rules',
                      style: Theme.of(context).textTheme.displayMedium,
                    )
                  ],
                ),
                adjustHieght(16),
                const CategoryButtons(),
                adjustHieght(16),
                Expanded(
                  child: ListView.builder(
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return RuleCard(ruleNumber: index + 1);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
