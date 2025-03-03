import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/module_manager/application/controller/internet_controller.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/application/presentation/widgets/task_container.dart';
import 'package:bizkit/module/task/application/presentation/widgets/task_textfrom_fireld.dart';
import 'package:bizkit/module/task/domain/model/task/get_single_task_model/get_single_task_model.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class TaskSearchScreen extends StatefulWidget {
  const TaskSearchScreen({super.key});

  @override
  State<TaskSearchScreen> createState() => _TaskSearchScreenState();
}

class _TaskSearchScreenState extends State<TaskSearchScreen> {
  bool showClose = false;
  @override
  Widget build(BuildContext context) {
    final taskController = Get.find<CreateTaskController>();
    final internetConnectinController =
        Get.find<InternetConnectionController>();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      GoRouter.of(context).pop(context);
                      taskController.taskSearchController.clear();
                      FocusScope.of(context).unfocus();
                    },
                    child: CircleAvatar(
                      backgroundColor: Theme.of(context).colorScheme.onPrimary,
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        size: 18.sp,
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                    ),
                  ),
                  adjustWidth(20.w),
                  Text(
                    'Find your tasks',
                    style: Theme.of(context).textTheme.displayMedium,
                  )
                ],
              ),
            ),
            adjustHieght(10.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Hero(
                tag: 'taskSearch',
                child: TaskTextField(
                  showBorder: true,
                  autofocus: true,
                  controller: taskController.taskSearchController,
                  fillColor: knill,
                  onChanged: (value) {
                    taskController.searchTasks();
                    setState(() {
                      showClose =
                          taskController.taskSearchController.text.isNotEmpty;
                    });
                  },
                  onTapOutside: () => FocusScope.of(context).unfocus(),
                  hintText: 'Search for a task...',
                  suffixIcon: taskController.taskSearchController.text.isEmpty
                      ? const Icon(
                          Icons.manage_search_sharp,
                          size: 25,
                          weight: 2,
                        )
                      : IconButton(
                          onPressed: () {
                            taskController.taskSearchController.clear();
                            taskController.searchTasks();
                            setState(() {
                              showClose = taskController
                                  .taskSearchController.text.isNotEmpty;
                            });
                          },
                          icon: const Icon(Icons.close),
                        ),
                ),
              ),
            ),
            adjustHieght(15.h),
            Expanded(
              child: Obx(
                () {
                  if (taskController.taskSearchLoading.value) {
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      child: ShimmerLoaderTaskContainer(
                        height: 50.h,
                        itemCount: 10,
                        width: double.infinity,
                      ),
                    );
                  } else if (!internetConnectinController
                          .isConnectedToInternet.value &&
                      taskController.tasksSearch.isEmpty) {
                    return SizedBox(
                        width: 320.w,
                        child: InternetConnectionLostWidget(
                          onTap: () {
                            taskController.searchTasks();
                          },
                        ));
                  } else if (taskController.tasksSearch.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ErrorRefreshIndicator(
                        image: emptyNodata2,
                        errorMessage:
                            'No tasks found. Try searching with a different keyword.',
                        onRefresh: () {
                          taskController.searchTasks();
                        },
                      ),
                    );
                  } else {
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: ListView.builder(
                        controller: taskController.taskSearchScrollController,
                        itemCount: taskController.tasksSearch.length +
                            (taskController.taskSearchLoadMoreLoading.value
                                ? 1
                                : 0),
                        itemBuilder: (context, index) {
                          if (index == taskController.tasksSearch.length &&
                              taskController.taskSearchLoadMoreLoading.value) {
                            return Padding(
                              padding: EdgeInsets.symmetric(horizontal: 5.w),
                              child: ShimmerLoaderTaskContainer(
                                height: 50.h,
                                itemCount: 1,
                                width: double.infinity,
                              ),
                            );
                          } else {
                            return GestureDetector(
                              onTap: () {
                                taskController.fetchSingleTask(
                                  singleTaskModel: GetSingleTaskModel(
                                      taskId: taskController
                                              .tasksSearch[index].id ??
                                          ''),
                                );
                                GoRouter.of(context).pushNamed(
                                  Routes.taskDeail,
                                  pathParameters: {
                                    "taskId":
                                        taskController.tasksSearch[index].id ??
                                            ''
                                  },
                                );
                              },
                              child: TaskContainer(
                                index: index,
                                typeTask: taskController.tasksSearch[index],
                              ),
                            );
                          }
                        },
                      ),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
