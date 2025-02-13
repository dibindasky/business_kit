import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_filter_model/leaves_filter_model.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LeavesTabView extends StatelessWidget {
  const LeavesTabView({
    super.key,
    required this.tabController,
  });

  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    final LeaveController leaveController = Get.find<LeaveController>();
    return Expanded(
      child: TabBarView(
        physics: const NeverScrollableScrollPhysics(),
        controller: tabController,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: RefreshIndicator(
              onRefresh: () async {
                DateTime today = DateTime.now();
                // Upcoming leaves
                leaveController.upcomingOrPast.value = true;

                leaveController.filterFromDate.value =
                    "${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";
                leaveController.filterToDate.value = "${today.year}-12-31";
                leaveController.getUpcomingLeaveRequests(
                  leavesFilter: LeavesFilterModel(
                    fromDate: leaveController.filterFromDate.value,
                    toDate: leaveController.filterToDate.value,
                  ),
                );
              },
              child: Obx(
                () {
                  if (leaveController.isFetchingUpcomingLeaves.value) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: ShimmerLoader(
                        itemCount: 5,
                        height: 90.h,
                        width: double.infinity,
                        seprator: kHeight5,
                      ),
                    );
                  } else if (leaveController.upcomingLeves.isEmpty) {
                    return ErrorRefreshIndicator(
                      onRefresh: () {
                        DateTime today = DateTime.now();
                        // Upcoming leaves
                        leaveController.upcomingOrPast.value = true;

                        leaveController.filterFromDate.value =
                            "${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";
                        leaveController.filterToDate.value =
                            "${today.year}-12-31";
                        leaveController.getUpcomingLeaveRequests(
                          leavesFilter: LeavesFilterModel(
                            fromDate: leaveController.filterFromDate.value,
                            toDate: leaveController.filterToDate.value,
                          ),
                        );
                      },
                      errorMessage: 'No Upcoming Leaves',
                      image: emptyNodata2,
                      shrinkWrap: true,
                    );
                  } else {
                    return ListView.separated(
                        // controller: leaveController.leavesScrollController,
                        separatorBuilder: (context, index) => kHeight5,
                        itemCount: leaveController.upcomingLeves.length,
                        itemBuilder: (context, index) {
                          final upcomingLeave =
                              leaveController.upcomingLeves[index];

                          // Handle null cases for dates
                          String fromDateStr = upcomingLeave.fromDate ?? '';
                          String toDateStr = upcomingLeave.toDate ?? '';
                          List<String> customDates =
                              upcomingLeave.customDates ?? [];

                          String displayDate = "";
                          int appliedDays = 1; // Default to 1 day
                          bool isCustomDates =
                              false; // Flag to check if using custom dates

                          if (fromDateStr.isNotEmpty && toDateStr.isNotEmpty) {
                            // Case 1: fromDate & toDate exist → Show range
                            displayDate =
                                "${DateTimeFormater.formatDateOnly(fromDateStr)} to ${DateTimeFormater.formatDateOnly(toDateStr)}";
                            appliedDays = DateTime.parse(toDateStr)
                                    .difference(DateTime.parse(fromDateStr))
                                    .inDays +
                                1;
                          } else if (customDates.isNotEmpty) {
                            // Case 2: customDates exist → Show all dates
                            displayDate = DateTimeFormater.formatDateOnly(
                                customDates.join(", "));
                            appliedDays = customDates.length;
                            isCustomDates = true;
                          } else if (fromDateStr.isNotEmpty) {
                            // Case 3: Only fromDate exists → Show single date
                            displayDate =
                                DateTimeFormater.formatDateOnly(fromDateStr);
                            appliedDays = 1;
                          }

                          return FadeInLeft(
                            animate: true,
                            child: Card(
                              elevation: 0,
                              child: Container(
                                width: 390.w,
                                height: 110.h,
                                decoration: BoxDecoration(
                                  borderRadius: kBorderRadius10,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text('Date',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall),
                                          Text(
                                            '${upcomingLeave.status}',
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall
                                                ?.copyWith(color: kyellow),
                                          ),
                                        ],
                                      ),
                                      adjustHieght(10.h),
                                      Text(
                                        displayDate,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium
                                            ?.copyWith(fontSize: 12.sp),
                                      ),
                                      adjustHieght(7.h),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(right: 5),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Apply Days',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall,
                                            ),
                                            Text(
                                              'Leave Category',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall,
                                            ),
                                          ],
                                        ),
                                      ),
                                      adjustHieght(7.h),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(right: 5),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              '$appliedDays ${isCustomDates ? "Day" : "Days"}', // Change to "Day" for custom dates
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displayMedium
                                                  ?.copyWith(fontSize: 12.sp),
                                            ),
                                            Text(
                                              '${upcomingLeave.leaveCategory}',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displayMedium
                                                  ?.copyWith(fontSize: 12.sp),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        });
                  }
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: RefreshIndicator(
              onRefresh: () async {
                DateTime today = DateTime.now();
                DateTime yesterday = today.subtract(const Duration(days: 1));

                // Past leaves
                leaveController.upcomingOrPast.value = false;
                leaveController.filterFromDate.value = "${today.year}-01-01";
                leaveController.filterToDate.value =
                    "${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')}";
                leaveController.getPastLeaveRequests(
                  leavesFilter: LeavesFilterModel(
                    fromDate: leaveController.filterFromDate.value,
                    toDate: leaveController.filterToDate.value,
                  ),
                );
              },
              child: Obx(
                () {
                  if (leaveController.isFetchingPastLeaves.value) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: ShimmerLoader(
                        itemCount: 5,
                        height: 90.h,
                        width: double.infinity,
                        seprator: kHeight5,
                      ),
                    );
                  } else if (leaveController.pastLeaves.isEmpty) {
                    return ErrorRefreshIndicator(
                      onRefresh: () {
                        DateTime today = DateTime.now();
                        DateTime yesterday =
                            today.subtract(const Duration(days: 1));

                        // Past leaves
                        leaveController.upcomingOrPast.value = false;
                        leaveController.filterFromDate.value =
                            "${today.year}-01-01";
                        leaveController.filterToDate.value =
                            "${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')}";
                        leaveController.getPastLeaveRequests(
                          leavesFilter: LeavesFilterModel(
                            fromDate: leaveController.filterFromDate.value,
                            toDate: leaveController.filterToDate.value,
                          ),
                        );
                      },
                      errorMessage: 'No Past Leaves',
                      image: emptyNodata2,
                      shrinkWrap: true,
                    );
                  } else {
                    return ListView.separated(
                      separatorBuilder: (context, index) => kHeight5,
                      itemCount: leaveController.pastLeaves.length,
                      itemBuilder: (context, index) {
                        final pastLeave = leaveController.pastLeaves[index];
                        // Handle null cases for dates
                        String fromDateStr = pastLeave.fromDate ?? '';
                        String toDateStr = pastLeave.toDate ?? '';
                        List<String> customDates = pastLeave.customDates ?? [];

                        String displayDate = "";
                        int appliedDays = 1; // Default to 1 day
                        bool isCustomDates =
                            false; // Flag to check if using custom dates

                        if (fromDateStr.isNotEmpty && toDateStr.isNotEmpty) {
                          // Case 1: fromDate & toDate exist → Show range
                          displayDate =
                              "${DateTimeFormater.formatDateOnly(fromDateStr)} to ${DateTimeFormater.formatDateOnly(toDateStr)}";
                          appliedDays = DateTime.parse(toDateStr)
                                  .difference(DateTime.parse(fromDateStr))
                                  .inDays +
                              1;
                        } else if (customDates.isNotEmpty) {
                          // Case 2: customDates exist → Show all dates
                          displayDate = DateTimeFormater.formatDateOnly(
                              customDates.join(", "));
                          appliedDays = customDates.length;
                          isCustomDates = true;
                        } else if (fromDateStr.isNotEmpty) {
                          // Case 3: Only fromDate exists → Show single date
                          displayDate =
                              DateTimeFormater.formatDateOnly(fromDateStr);
                          appliedDays = 1;
                        }
                        return FadeInRight(
                          animate: true,
                          child: Card(
                            elevation: 0,
                            child: Container(
                              width: 390.w,
                              height: 110.h,
                              decoration: BoxDecoration(
                                borderRadius: kBorderRadius10,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    // mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text('Date',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall),
                                          Text(
                                            '${pastLeave.status}',
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall
                                                ?.copyWith(color: kgreen),
                                          ),
                                        ],
                                      ),
                                      adjustHieght(10.h),
                                      Text(
                                        displayDate,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium
                                            ?.copyWith(fontSize: 12.sp),
                                      ),
                                      adjustHieght(7.h),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(right: 5),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Apply Days',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall,
                                            ),
                                            Text(
                                              'Approved by',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall,
                                            ),
                                          ],
                                        ),
                                      ),
                                      adjustHieght(7.h),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(right: 5),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              '$appliedDays ${isCustomDates ? "Day" : "Days"}', // Change to "Day" for custom dates
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displayMedium
                                                  ?.copyWith(fontSize: 12.sp),
                                            ),
                                            Text(
                                              'Arun',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displayMedium
                                                  ?.copyWith(fontSize: 12.sp),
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
                        );
                      },
                    );
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
