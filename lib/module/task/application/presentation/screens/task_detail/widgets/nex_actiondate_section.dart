import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/module_manager/application/controller/internet_controller.dart';
import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/next_action_date/next_action_date_create_update_dialoge.dart';
import 'package:bizkit/module/task/application/presentation/screens/create_task/widgets/deadline_chooser.dart';
import 'package:bizkit/module/task/application/presentation/screens/task_detail/widgets/tag_selection_task_detail.dart';
import 'package:bizkit/module/task/application/presentation/widgets/task_textfrom_fireld.dart';
import 'package:bizkit/module/task/domain/model/folders/edit_task_responce/edit_task_responce.dart';
import 'package:bizkit/module/task/domain/model/folders/edit_task_responce/next_action_date.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class NextActionDateSection extends StatelessWidget {
  const NextActionDateSection({
    super.key,
    required this.taskId,
  });

  final String? taskId;

  @override
  Widget build(BuildContext context) {
    final taskController = Get.find<CreateTaskController>();
    final internetConnectinController =
        Get.find<InternetConnectionController>();
    return Card(
      elevation: 0,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            adjustHieght(5.h),
            Obx(() {
              final nextActionDate =
                  taskController.singleTask.value.nextActionDate;
              final isLoading = taskController.isLoading.value;
              if (taskController.isLoading.value) {
                return SizedBox(
                  height: 30.h,
                  child: ShimmerLoader(
                    height: 30.h,
                    itemCount: 5,
                    width: 80.w,
                    scrollDirection: Axis.horizontal,
                    seprator: const SizedBox(width: 8),
                  ),
                );
              } else if (nextActionDate?.isEmpty ?? true) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Next Action Dates',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(fontSize: 14),
                        ),
                        if ((taskController.singleTask.value.isCompleted !=
                                    true &&
                                taskController.singleTask.value.isKilled !=
                                    true) &&
                            taskController.singleTask.value.isOwned == true)
                          GestureDetector(
                              onTap: () {
                                if (internetConnectinController
                                    .isConnectedToInternet.value) {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return NADCreateAndUpdateDialog(
                                        taskId: taskId ?? '',
                                      );
                                    },
                                  );
                                } else {
                                  showCustomToast(
                                    message:
                                        'You must be online to create a next action date. Please check your internet connection.',
                                    backgroundColor: kred,
                                  );
                                }
                              },
                              child: const Icon(Icons.add)),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Center(
                      child: Text('No next action date available.',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(color: kGreyNormal, fontSize: 11)),
                    ),
                    adjustHieght(15.h),
                  ],
                );
              } else {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Next Action Dates',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(fontSize: 14)),
                        if (taskController.singleTask.value.isOwned == true)
                          GestureDetector(
                              onTap: () {
                                if (internetConnectinController
                                    .isConnectedToInternet.value) {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return NADCreateAndUpdateDialog(
                                        taskId: taskId ?? '',
                                      );
                                    },
                                  );
                                } else {
                                  showCustomToast(
                                    message:
                                        'You must be online to create a next action date. Please check your internet connection.',
                                    backgroundColor: kred,
                                  );
                                }
                              },
                              child: Icon(Icons.add))
                      ],
                    ),
                    adjustHieght(5.h),
                    Wrap(
                      spacing: 8.w,
                      runSpacing: 8.w,
                      children:
                          List.generate(nextActionDate?.length ?? 0, (index) {
                        final nextAction = nextActionDate?[index];
                        return FadeInUp(
                          from: index * 30,
                          child: GestureDetector(
                              onTap: () {
                                // showDialog(
                                //   context: context,
                                //   builder: (BuildContext context) {
                                //     return NADCreateAndUpdateDialog(
                                //       taskId: taskId ?? '',
                                //       taskController: taskController,
                                //       isEdit: true,
                                //       index: index,
                                //       nextActionDate: NextActionDate(
                                //           description: nextAction?.description,
                                //           date: nextAction?.date,
                                //           byWhom: nextAction?.userId),
                                //     );
                                //   },
                                // );
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      backgroundColor: Theme.of(context)
                                          .scaffoldBackgroundColor,
                                      title: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Next Action Date',
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall
                                                ?.copyWith(fontSize: 14),
                                          ),
                                          GestureDetector(
                                            onTap: () {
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
                                      content: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(18.0),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Flash(
                                                      animate: true,
                                                      child: Text(
                                                          'Action Date :',
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .displayMedium
                                                                  ?.copyWith(
                                                                    fontSize:
                                                                        13,
                                                                  )),
                                                    ),
                                                    Flash(
                                                      animate: true,
                                                      child: Text(
                                                          ' ${nextAction?.date}',
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .displayMedium
                                                                  ?.copyWith(
                                                                    fontSize:
                                                                        13,
                                                                  )),
                                                    ),
                                                  ],
                                                ),
                                                adjustHieght(10.h),
                                                Text(
                                                    textAlign: TextAlign.start,
                                                    '${nextAction?.description}',
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .displaySmall
                                                        ?.copyWith(
                                                            color:
                                                                kGreyNormal)),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),

                                      // actions: [
                                      //   Center(
                                      //     child: EventButton(
                                      //         width: double.infinity,
                                      //         color: neonNewLinearGradient,
                                      //         text: 'Update Next Action Date',
                                      //         onTap: () {
                                      //           Navigator.of(context).pop(context);
                                      //           showDialog(
                                      //             context: context,
                                      //             builder: (BuildContext context) {
                                      //               return NADCreateAndUpdateDialog(
                                      //                 nextActionDate: tag,
                                      //                 isEdit: true,
                                      //                 taskId: taskId ?? '',
                                      //                 taskController:
                                      //                     taskController,
                                      //               );
                                      //             },
                                      //           );
                                      //         }),
                                      //   ),
                                      // ],
                                    );
                                  },
                                );
                              },
                              child: NextActionChip(label: nextAction)),
                        );
                      }),
                    ),
                    adjustHieght(10.h),
                  ],
                );
              }
            })
          ],
        ),
      ),
    );
  }
}

