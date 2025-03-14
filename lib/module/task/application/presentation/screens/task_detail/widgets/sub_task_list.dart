import 'dart:developer';

import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/module_manager/application/controller/internet_controller.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/create_task/pop_up/sub_task_creation.dart';
import 'package:bizkit/module/task/application/presentation/screens/create_task/pop_up/sub_task_detail_view.dart';
import 'package:bizkit/module/task/domain/model/task/sub_task/completed_sub_task/completed_sub_task.dart';
import 'package:bizkit/module/task/domain/model/task/sub_task/delete_sub_task_model/delete_sub_task_model.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:bizkit/utils/show_dialogue/dailog.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class TaskDetailSubtasksSection extends StatelessWidget {
  const TaskDetailSubtasksSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CreateTaskController>();
    final internetConnectinController =
        Get.find<InternetConnectionController>();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Row(
              children: [
                Text(
                  'Subtasks',
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall
                      ?.copyWith(fontSize: 14),
                ),
                const Spacer(),
                Obx(
                  () {
                    if ((controller.singleTask.value.isCompleted != true &&
                            controller.singleTask.value.isKilled != true) &&
                        controller.singleTask.value.isOwned == true) {
                      return GestureDetector(
                        onTap: () {
                          if (internetConnectinController
                              .isConnectedToInternet.value) {
                            showDialog(
                              context: context,
                              builder: (context) => SubTaskCreationCustomDialog(
                                taskId: controller.singleTask.value.id,
                                afterTaskCreation: true,
                              ),
                            );
                          } else {
                            showCustomToast(
                              message:
                                  'You must be online to create a new subtask. Please check your internet connection.',
                              backgroundColor: kred,
                            );
                          }
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 7.h, horizontal: 10.w),
                          decoration: BoxDecoration(
                              color: kneon, borderRadius: kBorderRadius5),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.add,
                                size: 15,
                                color: kwhite,
                              ),
                              adjustWidth(5.w),
                              Text(
                                'Add Sub Task',
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(color: kwhite),
                              )
                            ],
                          ),
                        ),
                      );
                    } else {
                      return kempty;
                    }
                  },
                ),
              ],
            ),
          ),
          adjustHieght(5.h),
          Obx(
            () {
              if (controller.isLoading.value) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: ShimmerLoader(
                    height: 30.h,
                    itemCount: 3,
                    width: 80.w,
                    seprator: const SizedBox(
                      height: 10,
                    ),
                  ),
                );
              } else if (controller.singleTask.value.subTask?.isEmpty ?? true) {
                return Center(
                  child: Column(
                    children: [
                      adjustHieght(20.h),
                      Text(
                        'No subtasks added yet.',
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall
                            ?.copyWith(fontSize: 11, color: kGreyNormal),
                      ),
                      adjustHieght(150.h)
                    ],
                  ),
                );
              } else {
                return Obx(
                  () => ListView.builder(
                    itemCount: controller.singleTask.value.subTask?.length,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final subTask =
                          controller.singleTask.value.subTask?[index];
                      return FadeInLeft(
                        from: index * 30,
                        child: GestureDetector(
                          onTap: () {},
                          child: SubTaskTileDetailPage(
                              isKilled:
                                  controller.singleTask.value.isKilled ?? false,
                              taskId: controller.singleTask.value.id,
                              subTaskTitle: subTask?.title ?? '',
                              subTaskDes: subTask?.description ?? '',
                              subTaskId: subTask?.id ?? '',
                              isCompleted:
                                  controller.singleTask.value.isCompleted ??
                                      false,
                              isSubTaskCompleted: subTask?.isCompleted,
                              duration: subTask?.duration ?? '',
                              isOwned:
                                  controller.singleTask.value.isOwned ?? false),
                        ),
                      );
                    },
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}

class SubTaskTileDetailPage extends StatelessWidget {
  const SubTaskTileDetailPage(
      {super.key,
      this.subTaskTitle,
      this.subTaskDes,
      this.subTaskId,
      this.taskId,
      this.isCompleted,
      this.duration,
      this.isKilled,
      this.isSubTaskCompleted,
      this.isOwned});

  final String? subTaskTitle;
  final String? subTaskDes;
  final String? subTaskId;
  final String? taskId;
  final bool? isCompleted;
  final String? duration;
  final bool? isOwned;
  final bool? isKilled;
  final bool? isSubTaskCompleted;

  @override
  Widget build(BuildContext context) {
    // log('isOwned  ===> $isOwned');
    // log('isCompleted  ===> $isCompleted');
    // log('isKilled  ===> $isKilled');
    String? formattedDuration = _formatDuration(duration);
    String formatDateTimeWithTimeZone(DateTime dateTime) {
      final DateFormat formatter = DateFormat("yyyy-MM-ddTHH:mm:ss.SSS");
      final String formattedDate = formatter.format(dateTime);
      const String timeZoneOffset = "+00:00";
      return "$formattedDate$timeZoneOffset";
    }

    final taskController = Get.find<CreateTaskController>();
    final internetConnectinController =
        Get.find<InternetConnectionController>();
    return GestureDetector(
      onTap: () {
        // showDialog(
        //   context: context,
        //   builder: (context) => SubTaskDetailView(
        //     duration: duration,
        //     subTaskDes: subTaskDes,
        //     subTaskTitle: subTaskTitle,
        //   ),
        // );
        showModalBottomSheet(
          context: context,
          enableDrag: true,
          isScrollControlled: true,
          showDragHandle: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.4,
            minHeight: isSubTaskCompleted == true
                ? MediaQuery.of(context).size.height * 0.3
                : MediaQuery.of(context).size.height * 0.2,
            maxWidth: double.infinity,
            minWidth: double.infinity,
          ),
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// **Title Row**
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          subTaskTitle ?? 'Subtask Title',
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(fontSize: 16, color: kneon),
                        ),
                      ),
                      if (isSubTaskCompleted == true)
                        const Icon(Icons.check_circle_rounded,
                            color: kblack, size: 24),
                    ],
                  ),

                  const SizedBox(height: 12),

                  /// **Description**
                  Text(
                    subTaskDes ?? 'No description available.',
                    textAlign: TextAlign.start,
                    maxLines: 5,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(color: kGreyNormal),
                  ),

                  const SizedBox(height: 20),

                  /// **Duration**
                  if (formattedDuration != null)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .primary
                            .withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.timelapse_sharp,
                              size: 20,
                              color: Theme.of(context).colorScheme.primary),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Total Time Taken : $formattedDuration',
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 5),
                ],
              ),
            );
          },
        );
      },
      child: Dismissible(
        key: Key(subTaskId ?? ''),
        confirmDismiss: (direction) async {
          if (direction == DismissDirection.startToEnd) {
            showConfirmationDialog(
              context,
              heading: 'Are you sure you want to delete',
              title: 'Delete Subtask',
              actionButton: 'Delete',
              onPressed: () {
                taskController.deleteSubTask(
                    context: context,
                    deletesubtask: DeleteSubTaskModel(
                        subTaskId: subTaskId ?? '', taskId: taskId ?? ''),
                    taskId: taskId ?? '');
              },
            );
            // showCustomConfirmationDialogue(
            //     context: context,
            //     buttonText: 'Delete',
            //     onTap: () {

            //     },
            //     title: 'Delete Subtask',
            //     description: 'Are you sure you want to delete this subtask ?');
          }
          return null;
        },
        direction: DismissDirection.startToEnd,
        child: Card(
          elevation: 0,
          child: Container(
            margin: (isSubTaskCompleted ?? false)
                ? EdgeInsets.symmetric(vertical: 10.h)
                : EdgeInsets.only(bottom: 8.h),
            padding: (isSubTaskCompleted ?? false)
                ? EdgeInsets.symmetric(vertical: 4.h, horizontal: 10.w)
                : EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
            decoration: BoxDecoration(
              borderRadius: kBorderRadius10,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        subTaskTitle ?? ' ',
                        style:
                            Theme.of(context).textTheme.displayMedium?.copyWith(
                                  color: kneon,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                      ),
                    ),
                    if (isSubTaskCompleted == true)
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.check_circle_rounded,
                              color: kblack,
                              size: 23,
                            ),
                            kHeight5
                          ],
                        ),
                      )
                    else
                      isOwned == true
                          ? Obx(
                              () => taskController.subTaskCompleteListLoading
                                      .contains(subTaskId)
                                  ? const Padding(
                                      padding: EdgeInsets.only(right: 10),
                                      child: SizedBox(
                                          height: 30,
                                          width: 30,
                                          child: LoadingAnimation()),
                                    )
                                  : PopupMenuButton(
                                      position: PopupMenuPosition.under,
                                      enabled: internetConnectinController
                                          .isConnectedToInternet.value,
                                      color: kwhite,
                                      icon: const Icon(
                                        Icons.more_vert_outlined,
                                      ),
                                      itemBuilder: (context) {
                                        List<PopupMenuItem<String>> items = [
                                          PopupMenuItem<String>(
                                            value: 'Edit subtask',
                                            onTap: () {
                                              showDialog(
                                                context: context,
                                                builder: (context) =>
                                                    SubTaskCreationCustomDialog(
                                                  taskId: taskId,
                                                  subtaskId: subTaskId,
                                                  subtaskTitile: subTaskTitle,
                                                  subtaskDescription:
                                                      subTaskDes,
                                                  afterTaskCreation: true,
                                                  isEdit: true,
                                                ),
                                              );
                                            },
                                            child: const Text(
                                              'Edit subtask',
                                              style: TextStyle(color: kblack),
                                            ),
                                          ),
                                          PopupMenuItem<String>(
                                            value: 'Delete subtask',
                                            onTap: () {
                                              showConfirmationDialog(
                                                context,
                                                heading:
                                                    'Are you sure you want to delete',
                                                title: 'Delete Subtask',
                                                actionButton: 'Delete',
                                                onPressed: () {
                                                  taskController.deleteSubTask(
                                                      context: context,
                                                      deletesubtask:
                                                          DeleteSubTaskModel(
                                                              subTaskId:
                                                                  subTaskId ??
                                                                      '',
                                                              taskId:
                                                                  taskId ?? ''),
                                                      taskId: taskId ?? '');
                                                },
                                              );
                                            },
                                            child: const Text(
                                              'Delete subtask',
                                              style: TextStyle(color: kblack),
                                            ),
                                          ),
                                          PopupMenuItem<String>(
                                            value: 'Complete subtask',
                                            onTap: () {
                                              showConfirmationDialog(
                                                context,
                                                heading:
                                                    'Are you sure you want to complete this subtask ?',
                                                title: 'Complete Subtask',
                                                actionButton: 'Complete',
                                                onPressed: () {
                                                  taskController
                                                      .completedSubTask(
                                                    completedSubTask:
                                                        CompletedSubTask(
                                                      isCompleted: true,
                                                      subTaskId:
                                                          subTaskId ?? '',
                                                      taskId: taskId ?? '',
                                                      totalTimeTaken:
                                                          formatDateTimeWithTimeZone(
                                                              DateTime.now()),
                                                    ),
                                                    context: context,
                                                  );
                                                },
                                              );
                                            },
                                            child: const Text(
                                              'Complete subtask',
                                              style: TextStyle(color: kblack),
                                            ),
                                          ),
                                        ];

                                        return items;
                                      },
                                    ),
                            )
                          : taskController.singleTask.value.isCompleted != true
                              ? Checkbox(
                                  shape: const CircleBorder(),
                                  value: isSubTaskCompleted,
                                  onChanged: (value) {
                                    showConfirmationDialog(
                                      context,
                                      heading:
                                          'Are you sure you want to complete this subtask ?',
                                      title: 'Complete Subtask',
                                      actionButton: 'Complete',
                                      onPressed: () {
                                        taskController.completedSubTask(
                                          completedSubTask: CompletedSubTask(
                                            isCompleted: value,
                                            subTaskId: subTaskId ?? '',
                                            taskId: taskId ?? '',
                                            totalTimeTaken:
                                                formatDateTimeWithTimeZone(
                                                    DateTime.now()),
                                          ),
                                          context: context,
                                        );
                                      },
                                    );
                                  },
                                )
                              : kempty,
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // adjustHieght(8.h),
                    Expanded(
                      child: Text(
                        subTaskDes ?? ' ',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style:
                            Theme.of(context).textTheme.displaySmall?.copyWith(
                                  color: kGreyNormal,
                                  fontSize: 11.sp,
                                ),
                      ),
                    ),
                    kWidth10,
                    if (isSubTaskCompleted == true)
                      Padding(
                        padding: const EdgeInsets.only(right: 5),
                        child: Text(
                          'Completed',
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(color: kGreyNormal, fontSize: 10.sp),
                        ),
                      )
                    else
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 5),
                            child: Text(
                              'Pending',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(color: kGreyNormal, fontSize: 10),
                            ),
                          ),
                          kHeight10
                        ],
                      )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  String? _formatDuration(String? duration) {
    if (duration == null || duration.isEmpty) return null;

    try {
      List<String> parts = duration.split(':');
      if (parts.length < 3) return duration;

      final int hours = int.parse(parts[0]);
      final int minutes = int.parse(parts[1]);
      final List<String> secondsAndMillis = parts[2].split('.');
      final int seconds = int.parse(secondsAndMillis[0]);

      StringBuffer result = StringBuffer();

      if (hours > 0) result.write('$hours hours ');
      if (minutes > 0 || hours > 0) result.write('$minutes minutes ');
      result.write('$seconds seconds');

      return result.toString().trim();
    } catch (e) {
      log('Error formatting duration: $e');
      return duration;
    }
  }
}
