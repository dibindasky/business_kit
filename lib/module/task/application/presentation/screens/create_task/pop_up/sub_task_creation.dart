import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/application/presentation/widgets/task_textfrom_fireld.dart';
import 'package:bizkit/module/task/domain/model/task/sub_task/edit_sub_task_model/edit_sub_task_model.dart';
import 'package:bizkit/module/task/domain/model/task/sub_task/sub_task_add_model/sub_task.dart';
import 'package:bizkit/module/task/domain/model/task/sub_task/sub_task_add_model/sub_task_add_model.dart';
import 'package:bizkit/module/task/domain/model/task/task_model/sub_task.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class SubTaskCreationCustomDialog extends StatelessWidget {
  const SubTaskCreationCustomDialog({
    super.key,
    this.afterTaskCreation,
    this.taskId,
    this.subtaskTitile,
    this.subtaskDescription,
    this.subtaskId,
    this.isEdit = false,
  });

  final bool? afterTaskCreation;
  final bool isEdit;
  final String? taskId;
  final String? subtaskTitile;
  final String? subtaskDescription;
  final String? subtaskId;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CreateTaskController>();

    final titleController = TextEditingController(text: subtaskTitile);
    final descriptionController =
        TextEditingController(text: subtaskDescription);

    final formKey = GlobalKey<FormState>(); // GlobalKey for Form

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      child: Container(
        padding: const EdgeInsets.all(20.0),
        width: 300,
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isEdit ? 'Edit Sub Task' : 'Create Sub Task',
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(fontSize: 15),
                  ),
                  GestureDetector(
                    onTap: () {
                      controller.subTaskLoading.value = false;
                      GoRouter.of(context).pop();
                    },
                    child: const CircleAvatar(
                      radius: 18,
                      backgroundColor: kblack,
                      child: Icon(
                        Icons.close,
                        color: kwhite,
                        size: 17,
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(height: 9.h),
              TaskTextField(
                fillColor: knill,
                // onTapOutside: () => FocusScope.of(context).unfocus(),
                hintText: 'Subtask Title',
                controller: titleController,
                maxLength: 50,

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Subtask title is required';
                  }
                  if (value.length < 3) {
                    return 'Subtask title must have at least 4 characters';
                  }
                  return null;
                },
              ),
              SizedBox(height: 10.h),
              TaskTextField(
                maxLines: 5,
                maxLength: 500, fillColor: knill,
                // onTapOutside: () => FocusScope.of(context).unfocus(),
                textCapitalization: TextCapitalization.sentences,
                hintText: 'Description',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Subtask description is required';
                  }
                  // if (value.length < 5) {
                  //   return 'Subtask description must have at least 4 characters';
                  // }
                  return null;
                },
                controller: descriptionController,
              ),
              SizedBox(height: 20.h),
              SizedBox(
                width: double.infinity,
                child: Obx(() => EventButton(
                      textColr: Theme.of(context).colorScheme.onTertiary,
                      color: neonNewLinearGradient,
                      text: controller.subTaskLoading.value
                          ? 'Loading....'
                          : isEdit
                              ? 'Save Changes'
                              : 'Create Sub Task',
                      onTap: () {
                        if (formKey.currentState?.validate() ?? false) {
                          if (isEdit) {
                            // Edit existing subtask
                            final editsubtask = EditSubTaskModel(
                              taskId: taskId ?? '',
                              subTaskId: subtaskId ?? '',
                              title: titleController.text,
                              description: descriptionController.text,
                            );
                            controller.editSubTask(
                                context: context,
                                editsubtask: editsubtask,
                                taskId: taskId ?? '');
                          } else {
                            // Create new subtask
                            final subtasks = SubTasks(
                              title: titleController.text,
                              description: descriptionController.text,
                              isCompleted: false,
                            );

                            if (afterTaskCreation == true) {
                              controller.addSubTask(
                                  context: context,
                                  newsubtask: SubTaskAddModel(
                                    taskId: taskId,
                                    subTask: subtasks,
                                  ),
                                  taskId: taskId ?? '');
                            } else {
                              controller.createSubtaskBeforeTaskCreation(
                                context: context,
                                subTask: SubTask(
                                  title: titleController.text,
                                  description: descriptionController.text,
                                  isCompleted: false,
                                ),
                              );
                              FocusScope.of(context).unfocus();
                              // GoRouter.of(context).pop();
                            }
                          }
                          // GoRouter.of(context).pop();
                        }
                      },
                    )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
