import 'dart:developer';

import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/create_task/widgets/container_textfield_dummy.dart';
import 'package:bizkit/module/task/domain/model/folders/edit_task_responce/next_action_date.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/bottom_sheets/date_bottom_sheet.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class DeadlineChooserCreateTask extends StatelessWidget {
  const DeadlineChooserCreateTask(
      {super.key,
      required this.onPressed,
      this.showTitle = false,
      this.deadlineFromEdit = false,
      this.fromCreate = false});

  final Function(String) onPressed;
  final bool showTitle;
  final bool fromCreate;
  final bool? deadlineFromEdit;
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CreateTaskController>();
    final dateController = TextEditingController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        showTitle ? adjustHieght(10.h) : kempty,
        showTitle
            ? Text('Deadline',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ))
            : kempty,
        showTitle ? adjustHieght(3.h) : kempty,
        InkWell(
          onTap: () => showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (BuildContext context) {
              log('date : ${controller.singleTask.value.deadLine}');
              final date = fromCreate
                  ? (controller.deadlineDateForTaskCreation.value.isEmpty
                      ? []
                      : controller.deadlineDateForTaskCreation.value.split('-'))
                  : controller.singleTask.value.deadLine == ''
                      ? []
                      : controller.singleTask.value.deadLine?.split('-') ?? [];
              DateTime? initial;
              if (date.isNotEmpty) {
                initial = DateTime(
                  int.parse(date.first),
                  int.parse(date[1]),
                  int.parse(date.last),
                );
                // if (initial.isBefore(DateTime.now())) {
                //   initial = null;
                // }
              }
              return DatePickingBottomSheet(
                year: 0,
                last: 500,
                initialDate: initial,
                onPressed: onPressed,
                datePicker: dateController,
                firstDate: fromCreate
                    ? null
                    : DateTime.tryParse(
                        controller.singleTask.value.createdAt ?? ''),
              );
            },
          ),
          child: Obx(
            () => Card(
              elevation: 0,
              child: ContainerTextFieldDummy(
                text: deadlineFromEdit == false
                    ? controller.deadlineDateForTaskCreation.value.isEmpty
                        ? 'Choose Deadline'
                        : controller.deadlineDateForTaskCreation.value
                    : controller.singleTask.value.deadLine == ''
                        ? 'Choose Deadline'
                        : controller.singleTask.value.deadLine ?? '',
                suffixIcon: Iconsax.calendar_add,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class DeadlineChooserNextActionDate extends StatelessWidget {
  const DeadlineChooserNextActionDate({
    super.key,
    required this.onPressed,
    this.showTitle = false,
    this.nextActionFromEdit = false,
    this.nextActionDate,
    this.error = false,
  });

  final Function(String) onPressed;
  final bool showTitle;
  final bool? nextActionFromEdit;
  final NextActionDate? nextActionDate;
  final bool error;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CreateTaskController>();
    final dateController = TextEditingController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        showTitle ? adjustHieght(10.h) : kempty,
        showTitle
            ? Text('Date',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ))
            : kempty,
        showTitle ? adjustHieght(3.h) : kempty,
        InkWell(
          onTap: () => showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (BuildContext context) {
              final date = nextActionDate?.date == ''
                  ? []
                  : nextActionDate?.date?.split('-') ?? [];
              return DatePickingBottomSheet(
                year: 0,
                last: 500,
                initialDate: date.isNotEmpty
                    ? DateTime(
                        int.parse(date.first),
                        int.parse(date[1]),
                        int.parse(date.last),
                      )
                    : null,
                onPressed: onPressed,
                datePicker: dateController,
              );
            },
          ),
          child: Card(
            elevation: 0,
            child: ContainerTextFieldDummy(
              borderColor: error ? kred : null,
              text: nextActionFromEdit == false
                  ? controller.nextActionDate.value.isEmpty
                      ? 'Choose date'
                      : controller.nextActionDate.value
                  : nextActionDate?.date == ''
                      ? 'Choose date'
                      : nextActionDate?.date ?? '',
              suffixIcon: Iconsax.calendar_add,
            ),
          ),
        ),
      ],
    );
  }
}
