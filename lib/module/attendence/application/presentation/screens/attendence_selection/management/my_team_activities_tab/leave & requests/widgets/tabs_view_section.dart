import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_filter_model/leaves_filter_model.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'upcoming_leaves_card.dart';

class AttedenceMsLeavesAndRequestsTabsViewsSection extends StatelessWidget {
  final TabController tabController;
  const AttedenceMsLeavesAndRequestsTabsViewsSection(
      {super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    final LeaveController leaveController = Get.find<LeaveController>();
    return Expanded(
      child: TabBarView(
        physics: const NeverScrollableScrollPhysics(),
        controller: tabController,
        children: [
          Obx(() {
            if (leaveController.isFetchingUpcomingLeaves.value) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: ShimmerLoader(
                  itemCount: 5,
                  height: 140.h,
                  width: double.infinity,
                  seprator: kHeight5,
                ),
              );
            } else if (leaveController.upcomingLeveRequests.isEmpty) {
              return ErrorRefreshIndicator(
                onRefresh: () {
                  DateTime today = DateTime.now();
                  // Upcoming leaves
                  leaveController.upcomingOrPast.value = true;
                  leaveController.filterFromDate.value =
                      "${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";
                  leaveController.filterToDate.value = "${today.year}-12-31";
                  leaveController.getUpcomingLeaveRequests(
                    leavesFilter: LeavesFilterModel(
                      viewAll: true,
                      filterBy: 'pending',
                      fromDate: leaveController.filterFromDate.value,
                      toDate: leaveController.filterToDate.value,
                    ),
                  );
                },
                errorMessage: 'No Upcoming Leave Requests',
                image: emptyNodata2,
                shrinkWrap: true,
              );
            } else {
              return RefreshIndicator(
                onRefresh: () async {
                  DateTime today = DateTime.now();
                  // Upcoming leaves
                  leaveController.upcomingOrPast.value = true;
                  leaveController.filterFromDate.value =
                      "${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}";
                  leaveController.filterToDate.value = "${today.year}-12-31";
                  leaveController.getUpcomingLeaveRequests(
                    leavesFilter: LeavesFilterModel(
                      viewAll: true,
                      filterBy: 'pending',
                      fromDate: leaveController.filterFromDate.value,
                      toDate: leaveController.filterToDate.value,
                    ),
                  );
                },
                child: ListView.builder(
                  itemCount: leaveController.upcomingLeveRequests.length,
                  itemBuilder: (context, index) {
                    final upcomingLeaveReq =
                        leaveController.upcomingLeveRequests[index];
                    // Handle null cases for dates
                    String fromDateStr = upcomingLeaveReq.fromDate ?? '';
                    String toDateStr = upcomingLeaveReq.toDate ?? '';
                    List<String> customDates =
                        upcomingLeaveReq.customDates ?? [];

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
                      child: UpcomingLeavesCard(
                        requestId: upcomingLeaveReq.id ?? '',
                        imageUrl: upcomingLeaveReq.profilePicture ?? '',
                        appliedDays:
                            '$appliedDays ${isCustomDates ? "Day" : "Days"}',
                        date: displayDate,
                        employeeName: upcomingLeaveReq.name ?? '',
                        lastLeave: 'Jan 1st 2024',
                        leaveBalance: '15',
                        reason: upcomingLeaveReq.reason ?? '',
                      ),
                    );
                  },
                ),
              );
            }
          }),
          Obx(() {
            if (leaveController.isFetchingPastLeaves.value) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: ShimmerLoader(
                  itemCount: 5,
                  height: 140.h,
                  width: double.infinity,
                  seprator: kHeight5,
                ),
              );
            } else if (leaveController.pastLeaveRequests.isEmpty) {
              return ErrorRefreshIndicator(
                onRefresh: () {
                  DateTime today = DateTime.now();
                  DateTime yesterday = today.subtract(const Duration(days: 1));

                  // Past leaves
                  leaveController.upcomingOrPast.value = false;
                  leaveController.filterFromDate.value = "${today.year}-01-01";
                  leaveController.filterToDate.value =
                      "${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')}";
                  leaveController.getPastLeaveRequests(
                    leavesFilter: LeavesFilterModel(
                      viewAll: true,
                      filterBy: 'pending',
                      fromDate: leaveController.filterFromDate.value,
                      toDate: leaveController.filterToDate.value,
                    ),
                  );
                },
                errorMessage: 'No Past Leave Requests',
                image: emptyNodata2,
                shrinkWrap: true,
              );
            } else {
              return RefreshIndicator(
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
                      viewAll: true,
                      filterBy: 'pending',
                      fromDate: leaveController.filterFromDate.value,
                      toDate: leaveController.filterToDate.value,
                    ),
                  );
                },
                child: ListView.builder(
                  itemCount: leaveController.pastLeaveRequests.length,
                  itemBuilder: (context, inx) {
                    final pastLeaveReq = leaveController.pastLeaveRequests[inx];
                    // Handle null cases for dates
                    String fromDateStr = pastLeaveReq.fromDate ?? '';
                    String toDateStr = pastLeaveReq.toDate ?? '';
                    List<String> customDates = pastLeaveReq.customDates ?? [];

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
                      child: UpcomingLeavesCard(
                        requestId: pastLeaveReq.id ?? '',
                        imageUrl: pastLeaveReq.profilePicture ?? '',
                        appliedDays:
                            '$appliedDays ${isCustomDates ? "Day" : "Days"}',
                        date: displayDate,
                        employeeName: pastLeaveReq.name ?? '',
                        lastLeave: 'Jan 1st 2024',
                        leaveBalance: '15',
                        reason: pastLeaveReq.reason ?? '',
                      ),
                    );
                  },
                ),
              );
            }
          }),
        ],
      ),
    );
  }
}
