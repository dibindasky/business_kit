import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/domain/model/task/get_single_task_model/get_single_task_model.dart';
import 'package:bizkit/utils/animations/expansion_tile.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class TaskTotalTimeAndExpenseView extends StatelessWidget {
  const TaskTotalTimeAndExpenseView({
    super.key,
    required this.taskId,
  });

  final String taskId;

  @override
  Widget build(BuildContext context) {
    final taskController = Get.find<CreateTaskController>();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
          child: Column(
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      GoRouter.of(context).pop(context);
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
                    'Total Time & Expense',
                    style: Theme.of(context).textTheme.displayMedium,
                  )
                ],
              ),
              adjustHieght(10.h),
              Padding(
                padding: const EdgeInsets.all(9.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Card(
                        elevation: 1,
                        child: Container(
                          height: 50.h,
                          decoration: BoxDecoration(
                            borderRadius: kBorderRadius10,
                            // border: Border.all(color: kneon),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      FittedBox(
                                        child: Text(
                                          'Time',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall,
                                        ),
                                      ),
                                      taskController.isLoading.value
                                          ? Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 5),
                                              child: ShimmerLoaderTile(
                                                height: 9.h,
                                                width: 100.w,
                                              ),
                                            )
                                          : FittedBox(
                                              child: Text(
                                                DateTimeFormater
                                                    .convertMinutesToHourMinuteFormat(
                                                        taskController
                                                                .singleTask
                                                                .value
                                                                .totalTime ??
                                                            0),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall,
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
                      child: Card(
                        elevation: 1,
                        child: Container(
                          height: 50.h,
                          decoration: BoxDecoration(
                            borderRadius: kBorderRadius10,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                CircleAvatar(
                                  child: Padding(
                                    padding: EdgeInsets.all(1.w),
                                    child: CircleAvatar(
                                        backgroundColor: kwhite,
                                        child: Image.asset(
                                          width: 20.w,
                                          color: kneon,
                                          taskExpenseIconImage,
                                        )),
                                  ),
                                ),
                                adjustWidth(8.w),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          'Expense',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall,
                                        ),
                                      ),
                                      taskController.isLoading.value
                                          ? Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 5),
                                              child: ShimmerLoaderTile(
                                                height: 9.h,
                                                width: 100.w,
                                              ),
                                            )
                                          : FittedBox(
                                              child: Text(
                                                NumberFormat.currency(
                                                        decimalDigits: 0,
                                                        locale: "en_IN",
                                                        symbol: "₹")
                                                    .format(taskController
                                                            .singleTask
                                                            .value
                                                            .totalExpense ??
                                                        0),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall,
                                              ),
                                            ),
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
              ),
              Divider(
                thickness: 1,
                color: kGreyNormal.withOpacity(0.3),
              ),
              Obx(
                () {
                  if (taskController.loadingFortTaskExpenseAndTime.value) {
                    return ShimmerLoader(
                      seprator: kHeight10,
                      itemCount: 5,
                      height: 40.h,
                      width: double.infinity,
                    );
                  } else if (taskController.taskExpenseAndTime.isEmpty) {
                    return Expanded(
                      child: ErrorRefreshIndicator(
                        image: emptyNodata2,
                        errorMessage: 'No total expense and time  on the task',
                        onRefresh: () {
                          taskController.fetchTaskTotalTimeAndExpense(
                              context: context,
                              taskId: GetSingleTaskModel(taskId: taskId));
                        },
                      ),
                    );
                  } else {
                    return Expanded(
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: taskController.taskExpenseAndTime.length + 1,
                        separatorBuilder: (context, index) => kHeight5,
                        itemBuilder: (context, index) {
                          if (index ==
                              taskController.taskExpenseAndTime.length) {
                            return kHeight10;
                          }
                          return CustomExpansionTileWidget(
                            isBorder: true,
                            child: Card(
                              elevation: 1,
                              child: Column(
                                children: [
                                  ListTile(
                                    leading: CircleAvatar(
                                      child: NetworkImageWithLoader(
                                        radius: 50,
                                        errorWidget:
                                            Image.asset(userProfileDummy),
                                        taskController.taskExpenseAndTime[index]
                                                .profilePicture ??
                                            '',
                                      ),
                                    ),
                                    title: Text(
                                      taskController
                                              .taskExpenseAndTime[index].name ??
                                          'name',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall
                                          ?.copyWith(fontSize: 13),
                                    ),
                                    subtitle: Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            DateTimeFormater
                                                .convertMinutesToHourMinuteFormat(
                                                    taskController
                                                            .taskExpenseAndTime[
                                                                index]
                                                            .totalTime ??
                                                        0),
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall
                                                ?.copyWith(
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                          ),
                                        ),
                                        adjustWidth(6.w),
                                        Expanded(
                                          child: Text(
                                            NumberFormat.currency(
                                                    decimalDigits: 0,
                                                    locale: "en_IN",
                                                    symbol: "₹")
                                                .format(taskController
                                                        .taskExpenseAndTime[
                                                            index]
                                                        .totalExpense ??
                                                    0),
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall
                                                ?.copyWith(
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                          ),
                                        ),
                                      ],
                                    ),
                                    // trailing: const Column(
                                    //   mainAxisAlignment: MainAxisAlignment.end,
                                    //   crossAxisAlignment:
                                    //       CrossAxisAlignment.start,
                                    //   mainAxisSize: MainAxisSize.min,
                                    //   children: [],
                                    // ),
                                  ),
                                  // Padding(
                                  //   padding: const EdgeInsets.symmetric(
                                  //       horizontal: 20, vertical: 5),
                                  //   child:,
                                  // )
                                ],
                              ),
                            ),
                            children: List.generate(
                              taskController.taskExpenseAndTime[index].details
                                      ?.length ??
                                  0,
                              (detailIndex) => Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8.0, vertical: 4),
                                child: ClipPath(
                                  child: Card(
                                    elevation: 3,
                                    child: Container(
                                      padding: EdgeInsets.only(
                                          bottom: 10.w,
                                          top: 10.w,
                                          left: 10.w,
                                          right: 10.w),
                                      decoration: BoxDecoration(
                                          borderRadius: kBorderRadius10),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Card(
                                            elevation: 0,
                                            color: kneon.withOpacity(0.1),
                                            child: Container(
                                              width: double.infinity,
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 5.w,
                                                  vertical: 5.h),
                                              decoration: BoxDecoration(
                                                borderRadius: kBorderRadius5,
                                              ),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(5.0),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    // kHeight5,
                                                    Row(
                                                      children: [
                                                        Expanded(
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              FittedBox(
                                                                child: Text(
                                                                  "Money Spent on Task:",
                                                                  style: Theme.of(
                                                                          context)
                                                                      .textTheme
                                                                      .displaySmall,
                                                                ),
                                                              ),
                                                              kHeight5,
                                                              Text(
                                                                NumberFormat.currency(
                                                                        decimalDigits:
                                                                            0,
                                                                        locale:
                                                                            "en_IN",
                                                                        symbol:
                                                                            "₹")
                                                                    .format(taskController
                                                                            .taskExpenseAndTime[index]
                                                                            .details?[detailIndex]
                                                                            .expense ??
                                                                        0),
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .displaySmall,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Padding(
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  horizontal:
                                                                      5.w),
                                                          child: ColoredBox(
                                                              color: kGreyNormal
                                                                  .withOpacity(
                                                                      0.3),
                                                              child: SizedBox(
                                                                height: 30.w,
                                                                width: 1.w,
                                                              )),
                                                        ),
                                                        kWidth5,
                                                        Expanded(
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              FittedBox(
                                                                child: Text(
                                                                  "Time Spent on Task:",
                                                                  style: Theme.of(
                                                                          context)
                                                                      .textTheme
                                                                      .displaySmall,
                                                                ),
                                                              ),
                                                              kHeight5,
                                                              Text(
                                                                DateTimeFormater.convertMinutesToHourMinuteFormat(taskController
                                                                        .taskExpenseAndTime[
                                                                            index]
                                                                        .details?[
                                                                            detailIndex]
                                                                        .time ??
                                                                    0),
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .displaySmall,
                                                              ),
                                                            ],
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          kHeight5,
                                          Padding(
                                            padding: EdgeInsets.only(left: 5.w),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  taskController
                                                          .taskExpenseAndTime[
                                                              index]
                                                          .details?[detailIndex]
                                                          .description ??
                                                      '',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .displaySmall,
                                                ),
                                                adjustHieght(5.h),
                                                Align(
                                                  alignment: Alignment.topRight,
                                                  child: Text(
                                                    DateTimeFormater.formatTimeAMPMDate(
                                                        taskController
                                                                .taskExpenseAndTime[
                                                                    index]
                                                                .details?[
                                                                    detailIndex]
                                                                .updatedTime ??
                                                            ''),
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .displaySmall
                                                        ?.copyWith(
                                                            color: kGreyNormal,
                                                            fontSize: 9.sp),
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
        ),
      ),
    );
  }
}
