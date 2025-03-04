import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/create_task/pop_up/add_paricipant_pop_for_edit_task.dart';
import 'package:bizkit/module/task/domain/model/folders/edit_task_responce/edit_task_responce.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ParticipantsListBottomSheet extends StatelessWidget {
  const ParticipantsListBottomSheet(
      {super.key, this.taskId, this.isCompleted = false});
  final String? taskId;
  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    final taskController = Get.find<CreateTaskController>();
    return Obx(
      () {
        if (taskController.isLoading.value) {
          return SizedBox(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ShimmerLoader(
                height: 50.h,
                seprator: kHeight10,
                itemCount: 5,
                width: 300.w,
              ),
            ),
          );
        } else if (taskController.taskParticipants.isEmpty) {
          return Center(
            child: Text(
              'No Paricipants',
              style: Theme.of(context).textTheme.displaySmall,
            ),
          );
        } else {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Participants",
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(fontSize: 14.sp),
                    ),
                    if (!isCompleted)
                      FadeInRight(
                        animate: true,
                        child: Align(
                          alignment: Alignment.topRight,
                          child: EventButton(
                            text: 'Add Paricipants',
                            onTap: () {
                              taskController.searchParticipants();
                              taskController.searchController.clear();

                              showModalBottomSheet(
                                constraints:
                                    BoxConstraints(maxHeight: khieght * 0.8),
                                enableDrag: true,
                                isDismissible: true,
                                isScrollControlled: true,
                                context: context,
                                backgroundColor:
                                    Theme.of(context).scaffoldBackgroundColor,
                                builder: (context) =>
                                    const AddParticipentsBottomSheet(),
                              );
                            },
                            textColr: kneon,
                            outlineBorderClr: kneon,
                            color: neonNewLinearGradient,
                            outlineBorder: true,
                            borderRadius: 10,
                            hieght: 30,
                            textStyle: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(fontSize: 12.sp),
                            width: 120.w,
                          ),
                        ),
                      ),
                  ],
                ),
                adjustHieght(20.h),
                Expanded(
                  child: Stack(
                    children: [
                      ListView(
                        children: [
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: taskController.taskParticipants.length,
                            itemBuilder: (context, index) {
                              return Card(
                                elevation: 0,
                                // color: kneon.withOpacity(0.1),
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 10),
                                  decoration: const BoxDecoration(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  child: ListTile(
                                    leading: CircleAvatar(
                                      backgroundColor: kblack,
                                      // child: Text(
                                      //   taskController.singleTask.value
                                      //           .assignedToDetails![index].name
                                      //           ?.substring(0, 2)
                                      //           .toUpperCase() ??
                                      //       '',
                                      //   style: Theme.of(context).textTheme.bodyMedium,
                                      // ),
                                      child: NetworkImageWithLoader(
                                        taskController.taskParticipants[index]
                                                .profilePicture ??
                                            "",
                                        radius: 50,
                                        errorWidget: Text(
                                          taskController
                                                  .taskParticipants[index].name
                                                  ?.substring(0, 2)
                                                  .toUpperCase() ??
                                              '',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium,
                                        ),
                                      ),
                                    ),
                                    title: Text(
                                      taskController
                                              .taskParticipants[index].name ??
                                          'name',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall
                                          ?.copyWith(fontSize: 14),
                                    ),
                                    trailing: taskController.singleTask.value
                                                .createdUserDetails?.id ==
                                            taskController
                                                .taskParticipants[index].userId
                                        ? Text(
                                            'Creator',
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall,
                                          )
                                        : kempty,
                                  ),
                                ),
                              );
                            },
                          ),
                          Obx(() => ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: taskController
                                    .participantsNotAccepetYet.length,
                                itemBuilder: (context, index) {
                                  return Card(
                                    elevation: 0,
                                    // color: kneon.withOpacity(0.1),
                                    child: Container(
                                      margin: const EdgeInsets.only(bottom: 10),
                                      decoration: const BoxDecoration(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(10)),
                                      ),
                                      child: ListTile(
                                        leading: CircleAvatar(
                                          backgroundColor: kblack,
                                          child: NetworkImageWithLoader(
                                            taskController
                                                    .participantsNotAccepetYet[
                                                        index]
                                                    .profilePicture ??
                                                "",
                                            radius: 50,
                                            errorWidget: Text(
                                              taskController
                                                      .participantsNotAccepetYet[
                                                          index]
                                                      .name
                                                      ?.substring(0, 2)
                                                      .toUpperCase() ??
                                                  '',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium,
                                            ),
                                          ),
                                        ),
                                        title: Text(
                                          taskController
                                                  .participantsNotAccepetYet[
                                                      index]
                                                  .name ??
                                              'name',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(fontSize: 14),
                                        ),
                                        trailing: Text(
                                          'Pending',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(color: kyellow),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              )),
                          ListView.builder(
                            shrinkWrap: true,
                            // padding: EdgeInsets.only(bottom: 30.h),
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount:
                                taskController.addParticipantsList.length,
                            itemBuilder: (context, index) {
                              return Card(
                                elevation: 0,
                                // color: kneon.withOpacity(0.1),
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 10),
                                  decoration: const BoxDecoration(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                  ),
                                  child: ListTile(
                                    leading: CircleAvatar(
                                      backgroundColor: kblack,
                                      child: NetworkImageWithLoader(
                                        taskController
                                                .addParticipantsList[index]
                                                .profilePicture ??
                                            "",
                                        radius: 50,
                                        errorWidget: Text(
                                          taskController
                                                  .addParticipantsList[index]
                                                  .name
                                                  ?.substring(0, 2)
                                                  .toUpperCase() ??
                                              '',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium,
                                        ),
                                      ),
                                    ),
                                    title: Text(
                                      taskController.addParticipantsList[index]
                                              .name ??
                                          'name',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall
                                          ?.copyWith(fontSize: 14),
                                    ),
                                    trailing: GestureDetector(
                                        onTap: () {
                                          taskController.removeParticipants(
                                              taskController
                                                  .addParticipantsList[index]);
                                        },
                                        child: const CircleAvatar(
                                          radius: 13,
                                          backgroundColor: kblack,
                                          child: Icon(
                                            Icons.close,
                                            size: 16,
                                            color: kwhite,
                                          ),
                                        )),
                                  ),
                                ),
                              );
                            },
                          ),
                          adjustHieght(70.h),
                        ],
                      ),
                      if (taskController.addParticipantsList.isNotEmpty)
                        Positioned(
                            bottom: 10.h,
                            left: 20.w,
                            right: 20.w,
                            child: FadeInUp(
                              animate: true,
                              child: EventButton(
                                text: taskController.taskEditLoading.value
                                    ? 'Loading....'
                                    : 'Update',
                                onTap: () {
                                  if (taskController.taskEditLoading.value) {
                                    return;
                                  }
                                  if (taskController
                                      .addParticipantsList.isNotEmpty) {
                                    taskController.editTask(
                                        fromTaskDetail: true,
                                        taskModel: EditTaskModel(
                                          taskId: taskId ?? "",
                                          assignedTo: [],
                                        ),
                                        taskId: taskId ?? '',
                                        context: context);
                                  }
                                },
                                textColr: kwhite,
                                color: neonNewLinearGradient,
                                borderRadius: 10,
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(fontSize: 13.sp),
                                width: 300.w,
                              ),
                            )),
                    ],
                  ),
                ),
              ],
            ),
          );
        }
      },
    );
  }
}
