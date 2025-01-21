import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/application/presentation/widgets/drop_down.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PriorityRecurringDropDownItems extends StatelessWidget {
  const PriorityRecurringDropDownItems({super.key});

  @override
  Widget build(BuildContext context) {
    // String priority = 'Medium';
    // // String recurring = 'No';
    final controller = Get.find<CreateTaskController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Obx(() => CustomDropDown(
            label: 'Priority level',
            value: controller.priorityLevelEnumToString(
                controller.createPriorityLevel.value),
            items: const <String>['low', 'medium', 'high'],
            onChanged: (newValue) {
              controller.changePriorityLevel(
                  controller.priorityLevelStringToEnum(newValue ?? ''));
            })),
        adjustHieght(0.h),
        // CustomDropDown(
        //     label: 'Recurring',
        //     value: recurring,
        //     items: const <String>['No', 'Yes'],
        //     onChanged: (newValue) {}),
      ],
    );
  }
}
