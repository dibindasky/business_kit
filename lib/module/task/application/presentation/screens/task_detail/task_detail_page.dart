import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/application/controller/chat/message_count_controller.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/task_detail/widgets/attachments_task_detail.dart';
import 'package:bizkit/module/task/application/presentation/screens/task_detail/widgets/description_task_detail.dart';
import 'package:bizkit/module/task/application/presentation/screens/task_detail/widgets/nex_actiondate_section.dart';
import 'package:bizkit/module/task/application/presentation/screens/task_detail/widgets/sub_task_list.dart';
import 'package:bizkit/module/task/application/presentation/screens/task_detail/widgets/tag_selection_task_detail.dart';
import 'package:bizkit/module/task/application/presentation/screens/task_detail/widgets/task_detail_header_section.dart';
import 'package:bizkit/module/task/application/presentation/screens/task_detail/widgets/task_participants_details.dart';
import 'package:bizkit/module/task/application/presentation/widgets/no_access_task_error.dart';
import 'package:bizkit/module/task/domain/model/task/get_single_task_model/get_single_task_model.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class ScreenTaskDetailPage extends StatefulWidget {
  const ScreenTaskDetailPage({
    super.key,
    this.taskId,
    this.fromHeirarchy = false,
    this.fromNotification = false,
  });

  final String? taskId;
  final bool fromHeirarchy;
  final bool fromNotification;

  @override
  State<ScreenTaskDetailPage> createState() => _ScreenTaskDetailPageState();
}

class _ScreenTaskDetailPageState extends State<ScreenTaskDetailPage> {
  @override
  void initState() {
    super.initState();
    if (widget.taskId != null) {
      Get.find<CreateTaskController>().fetchSingleTask(
          singleTaskModel: GetSingleTaskModel(taskId: widget.taskId));
    }
    Get.find<CreateTaskController>().getSwipeCountFromLocal();
    Get.find<CreateTaskController>().isSwipeHintVisible.value =
        !widget.fromHeirarchy;
    // Hide hint after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      Get.find<CreateTaskController>().isSwipeHintVisible.value = false;
    });
  }

  @override
  didUpdateWidget(covariant ScreenTaskDetailPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.taskId != oldWidget.taskId) {
      Get.find<CreateTaskController>().fetchSingleTask(
          singleTaskModel: GetSingleTaskModel(taskId: widget.taskId));
    }
  }

  @override
  Widget build(BuildContext context) {
    final taskController = Get.find<CreateTaskController>();
    final messageCountController = Get.find<MessageCountController>();
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        _onBackButtonPressed(context, taskController);
      },
      child: GestureDetector(
        onHorizontalDragEnd: (details) {
          if (widget.fromHeirarchy) return;
          // Detect swipe from right to left
          if (details.primaryVelocity! < -100) {
            /// Saves the swipe count to local storage.
            taskController.saveSwipeCountToLocal();
            if (taskController.singleTask.value.id != null) {
              // Open Chat Section
              Get.find<ChatController>().connectChannel(context,
                  taskId: taskController.singleTask.value.id);

              GoRouter.of(context).push(
                Routes.taskChatScreen,
                extra: {
                  'active':
                      taskController.singleTask.value.isCompleted != true &&
                          taskController.singleTask.value.isKilled != true,
                  'taskTitle': taskController.singleTask.value.title ?? ''
                },
              );

              // Reset unread message count
              messageCountController.resetCount(
                  id: taskController.singleTask.value.id ?? '');
            }
          }
        },
        child: Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: RefreshIndicator(
                onRefresh: () async {
                  taskController.fetchSingleTask(
                      fromHeirarchy: widget.fromHeirarchy,
                      singleTaskModel:
                          GetSingleTaskModel(taskId: widget.taskId ?? ''));
                },
                child: Obx(
                  () {
                    if (taskController.fetchSingleTaskError.value &&
                        taskController.singleTask.value.title == null) {
                      return GestureDetector(
                        onTap: () {
                          taskController.fetchSingleTask(
                              singleTaskModel: GetSingleTaskModel(
                                  taskId: widget.taskId ?? ''));
                        },
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.refresh,
                                color: neonShade,
                              ),
                              Text(
                                'Tap to retry',
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(fontSize: 15),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                    return Stack(
                      children: [
                        SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              TaskDetailHeaderSection(
                                fromHeirarchy: widget.fromHeirarchy,
                                onBackPressed: () {
                                  _onBackButtonPressed(context, taskController);
                                },
                              ),
                              adjustHieght(10.h),
                              Obx(
                                () => taskController.accessDeninedError.value &&
                                        !taskController.isLoading.value
                                    ? const NoAccessErrorTaskWidget()
                                    : Column(
                                        children: [
                                          const TaskDetailUserInfoSection(),
                                          adjustHieght(5.h),
                                          const TaskDetailDescriptionSection(),
                                          // adjustHieght(5.h),
                                          // const TaskDetailStatusSection(),
                                          adjustHieght(5.h),
                                          NextActionDateSection(
                                              taskId: widget.taskId),
                                          adjustHieght(5.h),
                                          const TaskDetailAttachmentsSection(),
                                          adjustHieght(5.h),
                                          const TaskDetailTagsSection(),
                                          adjustHieght(15.h),
                                          const TaskDetailSubtasksSection(),
                                          adjustHieght(60.h),
                                        ],
                                      ),
                              )
                              // adjustHieght(150.h),
                            ],
                          ),
                        ),
                        Obx(() {
                          return taskController.isSwipeHintVisible.value
                              ? Positioned(
                                  right: 20,
                                  top: 40,
                                  child: FadeInRight(
                                    animate: true,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4, horizontal: 16),
                                      decoration: BoxDecoration(
                                        color: kneon.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            "Swipe for Chat",
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall,
                                          ),
                                          const SizedBox(width: 8),
                                          const Icon(
                                            Iconsax.arrow_left,
                                            size: 20,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                              : const SizedBox();
                        }),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
          floatingActionButton: Obx(() => taskController.isLoading.value ||
                  taskController.singleTask.value.id == null ||
                  (widget.fromHeirarchy &&
                      taskController.singleTask.value.isOwned == false)
              ? kempty
              : Obx(() {
                  final count = messageCountController.unreadCounts[
                          taskController.singleTask.value.id ?? ''] ??
                      0;
                  final mention = messageCountController.mentionsCount[
                          taskController.singleTask.value.id ?? ''] ??
                      0;
                  return FadeInUp(
                    animate: true,
                    child: Badge(
                      alignment: Alignment.topLeft,
                      backgroundColor: kneon,
                      largeSize: 20,
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      isLabelVisible: count != 0 && mention != 0,
                      label: (count != 0 && mention != 0)
                          ? Text(mention != 0 ? "$mention@" : count.toString())
                          : kempty,
                      child: FloatingActionButton(
                        backgroundColor: kblack,
                        elevation: 3,
                        autofocus: true,
                        onPressed: () {
                          Get.find<ChatController>().connectChannel(context,
                              taskId: taskController.singleTask.value.id);

                          /// pass active task or not as param [(taskController.singleTask.value.isCompleted !=true &&taskController.singleTask.value.isKilled !=true)]
                          GoRouter.of(context).push(
                            Routes.taskChatScreen,
                            extra: {
                              'active': taskController
                                          .singleTask.value.isCompleted !=
                                      true &&
                                  taskController.singleTask.value.isKilled !=
                                      true,
                              'taskTitle':
                                  taskController.singleTask.value.title ?? ''
                            },
                          );
                          messageCountController.resetCount(
                              id: taskController.singleTask.value.id ?? '');
                        },
                        isExtended: true,
                        child: const Icon(
                          Iconsax.message,
                          color: kneon,
                          // size: 30,
                        ),
                      ),
                    ),
                  );
                })),
        ),
      ),
    );
  }

  void _onBackButtonPressed(
      BuildContext context, CreateTaskController taskController) {
    if (widget.fromNotification) {
      context.goNamed(Routes.taskNavbar);
    } else {
      GoRouter.of(context).pop(context);
    }
    taskController.disConnectChannel();
  }
}
