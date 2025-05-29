import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/module_manager/application/controller/auth_controller.dart';
import 'package:bizkit/module/module_manager/application/controller/internet_controller.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/task_detail/widgets/participants_list_bottom_sheet.dart';
import 'package:bizkit/module/task/domain/model/task/get_single_task_model/get_single_task_model.dart';
import 'package:bizkit/module/task/domain/model/task/get_task_responce/assigned_to_detail.dart';
import 'package:bizkit/utils/animations/custom_shrinking_animation.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:bizkit/utils/widgets/circle_status_percentage.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:bizkit/utils/extensions/string/string_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';

class TaskDetailUserInfoSection extends StatelessWidget {
  const TaskDetailUserInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    final taskController = Get.find<CreateTaskController>();

    return Obx(() {
      // Add null check for task
      final task = taskController.singleTask.value;
      if (task == null) {
        return const Center(child: CircularProgressIndicator());
      }

      String formatDeadline(String? deadline) {
        if (deadline == null) return 'N/A';
        final DateTime? date = DateTime.tryParse(deadline);
        if (date == null) return 'N/A';
        return DateFormat('MMM d').format(date);
      }

      // Safe concatenation of participant names with null checking
      String participants = task.assignedToDetails?.isNotEmpty == true
          ? task.assignedToDetails!.map((e) => e.name ?? 'Unknown').join(', ')
          : 'None';

      return Stack(
        children: [
          // task type
          if (task.taskType?.isNotEmpty ?? false)
            Positioned(
              bottom: 0,
              left: 0,
              child: FadeInDown(
                child: Container(
                  margin: EdgeInsets.only(left: 10.w),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(blurRadius: 5, color: kblack.withOpacity(0.5))
                      ],
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(5.r),
                          bottomRight: Radius.circular(5.r))),
                  child: Text((task.taskType ?? 'N/A').capitalizeFirstChar(),
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            fontSize: 10.sp,
                            color: kwhite,
                          )),
                ),
              ),
            ),
          // spot light
          if (task.spotlightOn ?? false)
            Positioned(
              bottom: 0,
              right: 0,
              child: FadeInDown(
                child: Container(
                  margin: EdgeInsets.only(right: 10.w),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  decoration: BoxDecoration(
                      // border:Border.all(color: task.taskSpotLightColorChanger()) ,
                      boxShadow: [
                        BoxShadow(blurRadius: 5, color: kblack.withOpacity(0.5))
                      ],
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(5.r),
                          bottomRight: Radius.circular(5.r))),
                  child: Row(children: [
                    Flash(
                      child: Container(
                        decoration: const BoxDecoration(shape: BoxShape.circle),
                        // padding: EdgeInsets.all(0.5.w),
                        child: Icon(Icons.radio_button_checked,
                            color: task.taskSpotLightColorChanger(),
                            size: 10.sp),
                      ),
                    ),
                    adjustWidth(5.w),
                    Text(
                      'Spotlighted',
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            fontSize: 10.sp,
                            color: kwhite,
                          ),
                    )
                  ]),
                ),
              ),
            ),
          AnimatedPadding(
            duration: const Duration(milliseconds: 200),
            padding: EdgeInsets.only(
                bottom: ((task.taskType?.isNotEmpty ?? false) ||
                        (task.spotlightOn ?? false))
                    ? 10.h
                    : 0),
            child: Card(
              elevation: 0,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  borderRadius: kBorderRadius10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        // Created by or assigned by section
                        if (task.isOwned == true) ...[
                          Expanded(
                            child: Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: task.createdUserDetails
                                              ?.profilePicture?.isEmpty ??
                                          true
                                      ? klightDarkGrey
                                      : kneon,
                                  child: Padding(
                                    padding: EdgeInsets.all(1.w),
                                    child: task.createdUserDetails
                                                ?.profilePicture?.isNotEmpty ==
                                            true
                                        ? NetworkImageWithLoader(
                                            task.createdUserDetails
                                                    ?.profilePicture ??
                                                '',
                                            radius: 50,
                                            errorWidget:
                                                Image.asset(userProfileDummy),
                                          )
                                        : Text(
                                            task.createdUserDetails?.name
                                                        ?.isNotEmpty ==
                                                    true
                                                ? task.createdUserDetails!.name!
                                                    .substring(0, 2)
                                                    .toUpperCase()
                                                : '',
                                            style: textHeadStyle1,
                                          ),
                                  ),
                                ),
                                adjustWidth(7.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      if (taskController.isLoading.value)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5),
                                          child: ShimmerLoaderTile(
                                              height: 9.h, width: 50.w),
                                        )
                                      else
                                        Text(
                                          'Created By',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                        ),
                                      if (taskController.isLoading.value)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5),
                                          child: ShimmerLoaderTile(
                                              height: 9.h, width: 50.w),
                                        )
                                      else
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              task.createdUserDetails?.name ??
                                                  'Unknown',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall
                                                  ?.copyWith(fontSize: 11),
                                            ),
                                            FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: Text(
                                                ('${DateTimeFormater.formatDateOnly(task.createdAt ?? '')} ${DateTimeFormater.formatTimeOnly(task.createdAt ?? '')}'),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall
                                                    ?.copyWith(fontSize: 10),
                                              ),
                                            ),
                                          ],
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ] else ...[
                          // Assigned by section for non-owned tasks
                          Expanded(
                            child: Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: task.createdUserDetails
                                              ?.profilePicture?.isEmpty ??
                                          true
                                      ? klightDarkGrey
                                      : kneon,
                                  child: Padding(
                                    padding: EdgeInsets.all(1.w),
                                    child: task.createdUserDetails
                                                ?.profilePicture?.isNotEmpty ==
                                            true
                                        ? NetworkImageWithLoader(
                                            task.createdUserDetails
                                                    ?.profilePicture ??
                                                '',
                                            radius: 50,
                                            errorWidget:
                                                const Icon(Iconsax.user),
                                          )
                                        : Text(
                                            task.createdUserDetails?.name
                                                        ?.isNotEmpty ==
                                                    true
                                                ? task.createdUserDetails!.name!
                                                    .substring(0, 2)
                                                    .toUpperCase()
                                                : '',
                                            style: textHeadStyle1.copyWith(
                                                color: kwhite),
                                          ),
                                  ),
                                ),
                                adjustWidth(7.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      if (taskController.isLoading.value)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5),
                                          child: ShimmerLoaderTile(
                                              height: 9.h, width: 50.w),
                                        )
                                      else
                                        Text(
                                          'Assigned By',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall,
                                        ),
                                      if (taskController.isLoading.value)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5),
                                          child: ShimmerLoaderTile(
                                              height: 9.h, width: 50.w),
                                        )
                                      else
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              task.createdUserDetails?.name ??
                                                  'Unknown',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall,
                                            ),
                                            FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: Text(
                                                ('${DateTimeFormater.formatDateOnly(task.createdAt ?? '')} ${DateTimeFormater.formatTimeOnly(task.createdAt ?? '')}'),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall
                                                    ?.copyWith(fontSize: 10),
                                              ),
                                            )
                                          ],
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        // const Spacer(),
                        // Deadline section
                        kWidth20,
                        Expanded(
                          child: SizedBox(
                            child: Row(
                              children: [
                                CircleAvatar(
                                  child: Padding(
                                    padding: EdgeInsets.all(1.w),
                                    child: const CircleAvatar(
                                      backgroundColor: kneon,
                                      child: Icon(
                                        Iconsax.calendar_1,
                                      ),
                                    ),
                                  ),
                                ),
                                adjustWidth(10.w),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Deadline',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall
                                          ?.copyWith(
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                    ),
                                    if (taskController.isLoading.value)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5),
                                        child: ShimmerLoaderTile(
                                          height: 9.h,
                                          width: 50.w,
                                        ),
                                      )
                                    else
                                      Text(
                                        formatDeadline(task.deadLine),
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium
                                            ?.copyWith(fontSize: 13),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    adjustHieght(15.h),

                    // Participants section
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              List<AssignedToDetail> participants = List.from(
                                  taskController
                                          .singleTask.value.assignedToDetails ??
                                      []);

                              taskController.taskParticipants
                                  .assignAll(participants);
                              taskController.addParticipantsList.clear();
                              showModalBottomSheet(
                                context: context,
                                enableDrag: true,
                                constraints:
                                    BoxConstraints(maxHeight: khieght * 0.7),
                                isDismissible: true,
                                showDragHandle: true,
                                backgroundColor:
                                    Theme.of(context).scaffoldBackgroundColor,
                                builder: (context) =>
                                    ParticipantsListBottomSheet(
                                  isCompleted: taskController
                                          .singleTask.value.isCompleted ??
                                      false,
                                  taskId:
                                      taskController.singleTask.value.id ?? '',
                                ),
                              );
                            },
                            child: SizedBox(
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    child: Padding(
                                      padding: EdgeInsets.all(1.w),
                                      child: const CircleAvatar(
                                        backgroundColor: kneon,
                                        child: Icon(
                                          Iconsax.profile_2user,
                                        ),
                                      ),
                                    ),
                                  ),
                                  adjustWidth(10.w),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(
                                              'Participants (${task.assignedToDetails?.length ?? 0})',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall
                                                  ?.copyWith(
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  )),
                                        ),
                                        if (taskController.isLoading.value)
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 5),
                                            child: ShimmerLoaderTile(
                                                height: 9.h, width: 50.w),
                                          )
                                        else
                                          Text(
                                            participants,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        kWidth20,
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              final internetConnectinController =
                                  Get.find<InternetConnectionController>();
                              if ((taskController
                                              .singleTask.value.isCompleted !=
                                          true &&
                                      taskController
                                              .singleTask.value.isKilled !=
                                          true) &&
                                  taskController.singleTask.value.isOwned ==
                                      true) {
                                if (internetConnectinController
                                    .isConnectedToInternet.value) {
                                  showDialog(
                                      context: context,
                                      builder: (context) {
                                        return Dialog(
                                          insetAnimationCurve: Curves.easeIn,
                                          child: Padding(
                                            padding: const EdgeInsets.all(13),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                    left: 15,
                                                    top: 5,
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(
                                                        ((taskController
                                                                    .singleTask
                                                                    .value
                                                                    .status
                                                                    .replaceAll(
                                                                        ' ',
                                                                        ''))
                                                                .isEmpty)
                                                            ? 'Current Status 0%'
                                                            : "Current Status ${taskController.singleTask.value.status}%",
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .titleSmall
                                                            ?.copyWith(
                                                                fontSize: 14),
                                                      ),
                                                      GestureDetector(
                                                        onTap: () {
                                                          GoRouter.of(context)
                                                              .pop();
                                                        },
                                                        child:
                                                            const CircleAvatar(
                                                          radius: 20,
                                                          backgroundColor:
                                                              kblack,
                                                          child: Icon(
                                                            Icons.close,
                                                            color: kwhite,
                                                            size: 18,
                                                          ),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                kHeight10,
                                                Obx(() => SizedBox(
                                                      width: double.infinity,
                                                      child: CircularSlider(
                                                        isOwned: taskController
                                                                .singleTask
                                                                .value
                                                                .isOwned ??
                                                            false,
                                                        statusUpdate: true,
                                                        initialValue: (double.tryParse(
                                                                taskController
                                                                    .singleTask
                                                                    .value
                                                                    .status) ??
                                                            0.0),
                                                        onChanged: (value) {
                                                          taskController
                                                              .statusValueChanged(
                                                                  value: value);
                                                        },
                                                      ),
                                                    )),
                                                kHeight20,
                                                if (taskController.singleTask
                                                        .value.isOwned ==
                                                    true)
                                                  Center(
                                                    child: EventButton(
                                                      // width: double.infinity,
                                                      borderRadius: 10,
                                                      color:
                                                          const LinearGradient(
                                                              colors: [
                                                            kneon,
                                                            kneon
                                                          ]),
                                                      // showGradiant: false,
                                                      text: 'Update',
                                                      onTap: () {
                                                        taskController.statusChange(
                                                            context: context,
                                                            taskId: taskController
                                                                    .singleTask
                                                                    .value
                                                                    .id ??
                                                                '');
                                                        GoRouter.of(context)
                                                            .pop();
                                                      },
                                                    ),
                                                  ),
                                                kHeight15
                                              ],
                                            ),
                                          ),
                                        );
                                      });
                                } else {
                                  showCustomToast(
                                    message:
                                        'You must be online to change the task status. Please check your internet connection.',
                                    backgroundColor: kred,
                                  );
                                }
                              }
                            },
                            child: SizedBox(
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    child: Padding(
                                      padding: EdgeInsets.all(1.w),
                                      child: CircleAvatar(
                                        backgroundColor: kneon,
                                        child: Icon(
                                          taskController.singleTask.value
                                                      .isOwned ==
                                                  true
                                              ? Iconsax.edit
                                              : Iconsax.status_up,
                                        ),
                                      ),
                                    ),
                                  ),
                                  adjustWidth(10.w),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text('Task Status',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(
                                                overflow: TextOverflow.ellipsis,
                                              )),
                                      if (taskController.isLoading.value)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5),
                                          child: ShimmerLoaderTile(
                                              height: 9.h, width: 50.w),
                                        )
                                      else
                                        Obx(
                                          () {
                                            // return Pulse(
                                            //   // infinite: true,
                                            //   animate: true,
                                            //   child: Text(
                                            //     ((taskController
                                            //                 .singleTask.value.status
                                            //                 .replaceAll(' ', ''))
                                            //             .isEmpty)
                                            //         ? '0%'
                                            //         : '${taskController.singleTask.value.status}%',
                                            //     style: Theme.of(context)
                                            //         .textTheme
                                            //         .displayMedium
                                            //         ?.copyWith(
                                            //           fontSize: 13,
                                            //           overflow: TextOverflow.ellipsis,
                                            //         ),
                                            //   ),
                                            // );

                                            return TweenAnimationBuilder<int>(
                                              tween: IntTween(
                                                  begin: 0,
                                                  end: int.parse(
                                                      ((taskController
                                                                  .singleTask
                                                                  .value
                                                                  .status
                                                                  .replaceAll(
                                                                      ' ', ''))
                                                              .isEmpty)
                                                          ? '0'
                                                          : taskController
                                                              .singleTask
                                                              .value
                                                              .status)),
                                              duration:
                                                  const Duration(seconds: 1),
                                              builder: (context, value, child) {
                                                return FadeIn(
                                                  animate: true,
                                                  child: Text(
                                                    '$value%',
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .displayMedium
                                                        ?.copyWith(
                                                            fontSize: 13,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis),
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    adjustHieght(15.h),
                    // Time and expense section
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              if ((task.totalExpense != 0 &&
                                      task.totalExpense != null) ||
                                  (task.totalTime != 0 &&
                                      task.totalTime != null)) {
                                GoRouter.of(context).pushNamed(
                                  Routes.taskTotalTimeAndExpense,
                                  extra: task.id ?? '',
                                );
                                taskController.fetchTaskTotalTimeAndExpense(
                                  context: context,
                                  taskId:
                                      GetSingleTaskModel(taskId: task.id ?? ''),
                                );
                              }
                            },
                            child: Container(
                              height: 50.h,
                              decoration: BoxDecoration(
                                borderRadius: kBorderRadius10,
                                border: Border.all(color: kneon),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    CircleAvatar(
                                      child: Padding(
                                        padding: EdgeInsets.all(1.w),
                                        child: const CircleAvatar(
                                          backgroundColor: kwhite,
                                          child: Icon(
                                            Icons.access_time_filled_sharp,
                                            color: kneon,
                                          ),
                                        ),
                                      ),
                                    ),
                                    adjustWidth(8.w),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          FittedBox(
                                            child: Text(
                                              'Total Time',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall,
                                            ),
                                          ),
                                          adjustHieght(5.h),
                                          if (taskController.isLoading.value)
                                            ShimmerLoaderTile(
                                                height: 9.h,
                                                width: double.infinity)
                                          else
                                            FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: Text(
                                                DateTimeFormater
                                                    .convertMinutesToHourMinuteFormat(
                                                  task.totalTime ?? 0,
                                                ),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall
                                                    ?.copyWith(fontSize: 13.sp),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        adjustWidth(15.w),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              if ((task.totalExpense != 0 &&
                                      task.totalExpense != null) ||
                                  (task.totalTime != 0 &&
                                      task.totalTime != null)) {
                                GoRouter.of(context).pushNamed(
                                  Routes.taskTotalTimeAndExpense,
                                  extra: task.id ?? '',
                                );
                                taskController.fetchTaskTotalTimeAndExpense(
                                  context: context,
                                  taskId:
                                      GetSingleTaskModel(taskId: task.id ?? ''),
                                );
                              }
                            },
                            child: Container(
                              height: 50.h,
                              decoration: BoxDecoration(
                                borderRadius: kBorderRadius10,
                                border: Border.all(color: kneon),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    CircleAvatar(
                                      child: Padding(
                                        padding: EdgeInsets.all(1.w),
                                        child: CircleAvatar(
                                          backgroundColor: kwhite,
                                          child: Image.asset(
                                            taskExpenseIconImage,
                                            color: kneon,
                                            width: 20.w,
                                          ),
                                        ),
                                      ),
                                    ),
                                    adjustWidth(8.w),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          FittedBox(
                                            fit: BoxFit.scaleDown,
                                            child: Text(
                                              'Total Expense',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall,
                                            ),
                                          ),
                                          adjustHieght(5.h),
                                          if (taskController.isLoading.value)
                                            ShimmerLoaderTile(
                                                height: 9.h,
                                                width: double.infinity)
                                          else
                                            FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: TweenAnimationBuilder<int>(
                                                tween: IntTween(
                                                    begin: 0,
                                                    end:
                                                        task.totalExpense ?? 0),
                                                duration:
                                                    const Duration(seconds: 1),
                                                builder:
                                                    (context, value, child) {
                                                  return Text(
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .displaySmall
                                                        ?.copyWith(
                                                            fontSize: 13.sp),
                                                    NumberFormat.currency(
                                                            locale: "en_IN",
                                                            symbol: "₹",
                                                            decimalDigits: 0)
                                                        .format(value),
                                                  );
                                                },
                                              ),
                                            ),
                                          // FittedBox(
                                          //   child: Text(
                                          //     NumberFormat.currency(
                                          //             locale: "en_IN", symbol: "₹")
                                          //         .format(task.totalExpense ?? 0),
                                          //     style: Theme.of(context)
                                          //         .textTheme
                                          //         .displaySmall
                                          //         ?.copyWith(fontSize: 14),
                                          //   ),
                                          // ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    // visitors log
                    // if (task.recentVisitLogs?.isNotEmpty ?? false)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      height: (task.recentVisitLogs?.isNotEmpty ?? false)
                          ? null
                          : 0,
                      child: Column(
                        children: [
                          kHeight10,
                          ...List.generate(
                            (task.recentVisitLogs?.length ?? 0),
                            (index) {
                              final visitor = task.recentVisitLogs?[index];
                              if (visitor?.userId ==
                                  Get.find<AuthenticationController>()
                                      .currentUserId
                                      .value) {
                                return kempty;
                              }
                              return FadeInDown(
                                from: 20,
                                child: Card(
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 10.w, vertical: 5.h),
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Row(
                                            children: [
                                              const AnimatedGrowShrinkContainer(
                                                animate: true,
                                                milliseconds: 200,
                                                child: Icon(
                                                  Icons.radio_button_checked,
                                                  // color: Theme.of(context)
                                                  //     .colorScheme
                                                  //     .primary
                                                  color: kred,
                                                ),
                                              ),
                                              kWidth5,
                                              Expanded(
                                                child: Text(
                                                    '${visitor!.designation?.capitalizeFirstChar()} has viewed',
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .displaySmall),
                                              )
                                            ],
                                          ),
                                          Text(
                                              DateTimeFormater.timeAgoString(
                                                  visitor.time ?? '',
                                                  uts: false),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall
                                                  ?.copyWith(fontSize: 8.sp))
                                        ]),
                                  ),
                                ),
                              );
                            },
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
