import 'dart:async';
import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/module_manager/application/controller/internet_controller.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/create_task/pop_up/add_participant_pop_up.dart';
import 'package:bizkit/module/task/application/presentation/screens/create_task/widgets/attachments_chooser.dart';
import 'package:bizkit/module/task/application/presentation/screens/create_task/widgets/container_textfield_dummy.dart';
import 'package:bizkit/module/task/application/presentation/screens/create_task/widgets/deadline_chooser.dart';
import 'package:bizkit/module/task/application/presentation/screens/create_task/widgets/priority_recurring_dropdown_items.dart';
import 'package:bizkit/module/task/application/presentation/screens/create_task/widgets/sub_task_bulder.dart';
import 'package:bizkit/module/task/application/presentation/screens/create_task/widgets/tag_contaner.dart';
import 'package:bizkit/module/task/application/presentation/screens/create_task/widgets/task_type_radio_button.dart';
import 'package:bizkit/module/task/application/presentation/widgets/task_textfrom_fireld.dart';
import 'package:bizkit/module/task/domain/model/task/task_model/task_model.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:bizkit/utils/widgets/popup_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class ScreenAddTask extends StatelessWidget {
  ScreenAddTask({
    super.key,
    this.edit = false,
  });

  final bool edit;

  final internetConnectinController = Get.find<InternetConnectionController>();

  @override
  Widget build(BuildContext context) {
    // final taskCalenarcontroller = Get.find<TaskCalenderViewController>();
    final controller = Get.find<CreateTaskController>();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      // controller.searchParticipants();
    });

    return Scaffold(
      body: SafeArea(
        child: Obx(
          () {
            // final isLoading = controller.taskCreationLoading.value;
            return Stack(
              children: [
                SingleChildScrollView(
                  controller: controller.scrollController,
                  padding: EdgeInsets.only(bottom: 80.h),
                  child: Column(
                    children: [
                      PopupBackButton(
                        title: 'Create Task',
                        onTap: () {
                          GoRouter.of(context).pop(context);
                          controller.tags.clear();
                          controller.subTasks.clear();
                          controller.clearSelectedFiles();
                          controller.titleTaskController.clear();
                          controller.deadlineDateForTaskCreation.value = '';
                          controller.descriptionTaskController.clear();
                          controller.userslistNew.clear();
                        },
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 6.h),
                        child: Form(
                          key: controller.createTaskFormKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Title',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                      )),
                              adjustHieght(3.h),
                              TaskTextField(
                                onTapOutside: () =>
                                    FocusScope.of(context).unfocus(),
                                hintText: 'Title',
                                maxLength: 50,
                                controller: controller.titleTaskController,
                                validator: (value) {
                                  if (value!.trim().isEmpty) {
                                    return 'Title is required';
                                  }
                                  if (value.trim().length < 3) {
                                    return 'Title have minimum 3 characters';
                                  }
                                  return null;
                                },
                              ),
                              adjustHieght(10.h),
                              Text('Description',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                      )),
                              adjustHieght(3.h),
                              TaskTextField(
                                maxLines: 5,
                                maxLength: 1000,
                                hintText: 'Description',
                                textCapitalization:
                                    TextCapitalization.sentences,
                                controller:
                                    controller.descriptionTaskController,
                                validator: (value) {
                                  if (value!.trim().isEmpty) {
                                    return 'Description is required';
                                  }
                                  if (value.trim().length < 3) {
                                    return 'Description have minimum 3 characters';
                                  }
                                  return null;
                                },
                                onTapOutside: () =>
                                    FocusScope.of(context).unfocus(),
                              ),
                              adjustHieght(10.h),
                              Text('Task Type',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                      )),
                              adjustHieght(10.h),
                              const TaskTypeRadioButtons(),
                              adjustHieght(15.h),
                              controller.createTaskTupe.value ==
                                      TaskType.personal
                                  ? kempty
                                  : FadeIn(
                                      animate: true,
                                      child: Text('Assign to',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                              )),
                                    ),
                              controller.createTaskTupe.value ==
                                      TaskType.personal
                                  ? kempty
                                  : adjustHieght(3.h),
                              controller.createTaskTupe.value ==
                                      TaskType.personal
                                  ? kempty
                                  : FadeIn(
                                      animate: true,
                                      child: ContainerTextFieldDummy(
                                          text: 'Assign to',
                                          suffixIcon: Icons.arrow_right,
                                          onTap: () {
                                            controller.userslist.clear();
                                            controller.searchController.clear();
                                            controller.recentlySearched();
                                            showModalBottomSheet(
                                              constraints: BoxConstraints(
                                                  maxHeight: khieght * 0.8),
                                              enableDrag: true,
                                              isDismissible: true,
                                              isScrollControlled: true,
                                              context: context,
                                              builder: (context) =>
                                                  const AddParticipentBottomSheet(),
                                            );
                                          }),
                                    ),
                              controller.createTaskTupe.value ==
                                      TaskType.personal
                                  ? kempty
                                  : adjustHieght(5.h),
                              Obx(() {
                                final participants = controller.userslistNew;
                                return Wrap(
                                  spacing: 10.w,
                                  runSpacing: 0.h,
                                  children: participants
                                      .map((participant) => Chip(
                                            deleteIconColor: kblack,
                                            side:
                                                const BorderSide(color: kneon),
                                            label: Text(
                                              participant.name ?? '',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall,
                                            ),
                                            onDeleted: () {
                                              controller.removeParticipant(
                                                  participant);
                                            },
                                          ))
                                      .toList(),
                                );
                              }),

                              adjustHieght(10.h),
                              const PriorityRecurringDropDownItems(),
                              adjustHieght(15.h),
                              DeadlineChooserCreateTask(
                                showTitle: true,
                                fromCreate: true,
                                
                                onPressed: (date) {
                                  controller.deadlineDateForTaskCreation.value =
                                      date;
                                  FocusScope.of(context).unfocus();
                                },
                              ),
                              adjustHieght(10.h),
                              TagsContainer(),
                              adjustHieght(10.h),
                              const AttachmentChooserTaskCreation(),
                              adjustHieght(10.h),
                              SubTaskBuilder(),
                              adjustHieght(10.h),
                              // Center(
                              //   child: isLoading
                              //       ? const LoadingAnimation()
                              //       : EventButton(
                              //           textColr: kwhite,
                              //           color: neonNewLinearGradient,
                              //           width: 300.w,
                              //           text: edit
                              //               ? 'Save Changes'
                              //               : 'Create Task',
                              //           onTap: () {
                              //             if (internetConnectinController
                              //                 .isConnectedToInternet.value) {
                              //               createNewTask(controller, context);
                              //             } else {
                              //               showCustomToast(
                              //                 message:
                              //                     'You must be online to create a new task. Please check your internet connection.',
                              //                 backgroundColor: kred,
                              //               );
                              //             }
                              //           },
                              //         ),
                              // ),

                              // adjustHieght(50.h),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                    bottom: 10.h,
                    left: 20.w,
                    right: 20.w,
                    child: Obx(() {
                      final isLoading = controller.taskCreationLoading.value;
                      return Center(
                        child: isLoading
                            ? const LoadingAnimation()
                            : FadeInUp(
                                animate: true,
                                child: EventButton(
                                  textColr: kwhite,
                                  color: neonNewLinearGradient,
                                  borderRadius: 10,
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(fontSize: 13.sp),
                                  width: 300.w,
                                  text: edit ? 'Save Changes' : 'Create Task',
                                  onTap: () {
                                    if (internetConnectinController
                                        .isConnectedToInternet.value) {
                                      createNewTask(controller, context);
                                    } else {
                                      showCustomToast(
                                        message:
                                            'You must be online to create a new task. Please check your internet connection.',
                                        backgroundColor: kred,
                                      );
                                    }
                                  },
                                ),
                              ),
                      );
                    })),
              ],
            );
          },
        ),
      ),
    );
  }

  void createNewTask(CreateTaskController controller, BuildContext context) {
    if (controller.createTaskFormKey.currentState!.validate()) {
      var attachments =
          controller.convertFilesToAttachments(controller.selectedFiles);

      controller.createNewTask(
        context: context,
        task: TaskModel(
          title: controller.titleTaskController.text,
          description: controller.descriptionTaskController.text,
          deadLine: controller.deadlineDateForTaskCreation.value.isNotEmpty
              ? controller.deadlineDateForTaskCreation.value
              : '',
          assignedTo: [],
          attachments: attachments.isNotEmpty ? attachments : [],
          isCompleted: false,
          isKilled: false,
          priorityLevel: controller
              .priorityLevelEnumToString(controller.createPriorityLevel.value),
          recurrentTask: controller.createRecurring.value,
          subTask: controller.subTasks.isNotEmpty ? controller.subTasks : [],
          tags: controller.tags.isNotEmpty ? controller.tags : [],
          taskType:
              controller.taskTypeEnumToString(controller.createTaskTupe.value),
        ),
      );
      controller.deadlineDate.value = '';
    } else {
      Timer(
        const Duration(milliseconds: 300),
        () => controller.scrollController.animateTo(
            controller.scrollController.position.minScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.bounceIn),
      );
    }
  }
}
