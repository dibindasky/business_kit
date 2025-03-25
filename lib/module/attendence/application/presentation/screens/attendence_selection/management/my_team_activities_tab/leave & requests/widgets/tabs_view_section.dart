import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leave_details_bottom_sheet.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/request.dart';
import 'package:bizkit/module/module_manager/application/controller/internet_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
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

  /// Calculates applied days
  int _calculateAppliedDays(Request leave) {
    if (leave.fromDate != null && leave.toDate != null) {
      return DateTime.parse(leave.toDate ?? "")
              .difference(DateTime.parse(leave.fromDate ?? ""))
              .inDays +
          1;
    } else if (leave.customDates != null) {
      return leave.customDates?.length ?? 0;
    }
    return 1;
  }

  /// Formats leave date string
  String _formatLeaveDates(Request leave) {
    String fromDateStr = leave.fromDate ?? '';
    String toDateStr = leave.toDate ?? '';
    List<String> customDates = leave.customDates ?? [];

    try {
      if (fromDateStr.isNotEmpty && toDateStr.isNotEmpty) {
        return "${DateTimeFormater.formatDateOnly(fromDateStr)} to ${DateTimeFormater.formatDateOnly(toDateStr)}";
      } else if (customDates.isNotEmpty) {
        return customDates
            .map((date) => DateTimeFormater.formatDateOnly(date))
            .join(", ");
      } else if (fromDateStr.isNotEmpty) {
        return DateTimeFormater.formatDateOnly(fromDateStr);
      }
    } catch (e) {
      debugPrint("Error formatting leave dates: $e");
      return "Invalid Date";
    }
    return "Invalid Date";
  }

  @override
  Widget build(BuildContext context) {
    final LeaveController leaveController = Get.find<LeaveController>();
    return Expanded(
      child: TabBarView(
        physics: const NeverScrollableScrollPhysics(),
        controller: tabController,
        children: [
          _buildLeaveList(leaveController, true),
          _buildLeaveList(leaveController, false),
        ],
      ),
    );
  }

  Widget _buildLeaveList(LeaveController leaveController, bool isUpcoming) {
    final internetConnectinController =
        Get.find<InternetConnectionController>();
    return Obx(() {
      final isLoading = isUpcoming
          ? leaveController.isFetchingUpcomingLeaves.value
          : leaveController.isFetchingPastLeaves.value;
      final leaveRequests = isUpcoming
          ? leaveController.upcomingLeveRequests
          : leaveController.pastLeaveRequests;
      final isLoadMore = isUpcoming
          ? leaveController.isUpcomingLeavesLoadMore.value
          : leaveController.isPastLeavesLoadMore.value;
      final scrollController = isUpcoming
          ? leaveController.upcomingLeavesScrollController
          : leaveController.pastLeavesScrollController;

      if (isLoading) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: ShimmerLoader(
            itemCount: 5,
            height: 120.h,
            width: double.infinity,
            seprator: kHeight5,
          ),
        );
      } else if (!internetConnectinController.isConnectedToInternet.value &&
          leaveRequests.isEmpty) {
        return Center(
          child: SizedBox(
            width: 350.w,
            child: InternetConnectionLostWidget(
              onTap: () {
                isUpcoming
                    ? leaveController.getUpcomingLeaveRequests()
                    : leaveController.getPastLeaveRequests();
              },
            ),
          ),
        );
      } else if (leaveRequests.isEmpty) {
        return ErrorRefreshIndicator(
          refreshOrTryAgain: isUpcoming
              ? leaveController.isFetchingUpcomingLeavesError.value
              : leaveController.isFetchingPastLeavesError.value,
          onRefresh: () => isUpcoming
              ? leaveController.getUpcomingLeaveRequests()
              : leaveController.getPastLeaveRequests(),
          errorMessage: isUpcoming
              ? 'You have no upcoming leave requests.'
              : 'No past leave records found',
          image: emptyNodata2,
          shrinkWrap: true,
        );
      } else {
        return RefreshIndicator(
          onRefresh: () async => isUpcoming
              ? leaveController.getUpcomingLeaveRequests()
              : leaveController.getPastLeaveRequests(),
          child: ListView.builder(
            controller: scrollController,
            itemCount: leaveRequests.length + (isLoadMore ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == leaveRequests.length && isLoadMore) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: ShimmerLoader(
                    itemCount: 1,
                    height: 120.h,
                    width: double.infinity,
                  ),
                );
              }
              final leaveReq = leaveRequests[index];
              return Builder(
                builder: (context) {
                  return isUpcoming
                      ? FadeInLeft(
                          animate: true,
                          child: UpcomingLeavesCard(
                            onTap: () {
                              showModalBottomSheet(
                                  context: context,
                                  enableDrag: true,
                                  isDismissible: true,
                                  showDragHandle: true,
                                  isScrollControlled: true,
                                  constraints:
                                      BoxConstraints(maxHeight: khieght * 0.9),
                                  backgroundColor:
                                      Theme.of(context).scaffoldBackgroundColor,
                                  builder: (context) {
                                    return LeaveDetailsBottomSheet(
                                      fromManagement: true,
                                      appliedDays:
                                          _calculateAppliedDays(leaveReq),
                                      leave: leaveReq,
                                      customDates:
                                          leaveReq.cancelledDates ?? [],
                                      fromDate: leaveReq.fromDate ?? '',
                                      isCustomDates:
                                          leaveReq.customDates?.isNotEmpty ??
                                              false,
                                      displayDate: _formatLeaveDates(leaveReq),
                                      leaveId: leaveReq.id ?? '',
                                      cancelledDates: leaveReq.cancelledDates,
                                      text: leaveReq.status == 'approved'
                                          ? 'Approved By'
                                          : leaveReq.status == 'rejected'
                                              ? 'Rejected By'
                                              : '',
                                      textClr: leaveReq.status == 'pending'
                                          ? kyellow
                                          : leaveReq.status == 'approved'
                                              ? kgreen
                                              : leaveReq.status == 'rejected' ||
                                                      leaveReq.status ==
                                                          'cancelled'
                                                  ? kred
                                                  : kblack,
                                      toDate: leaveReq.toDate ?? '',
                                    );
                                  });
                            },
                            ifPastOrUpcoming: false,
                            requestId: leaveReq.id ?? '',
                            imageUrl: leaveReq.profilePicture ?? '',
                            appliedDays:
                                '${_calculateAppliedDays(leaveReq)} Days',
                            date: _formatLeaveDates(leaveReq),
                            employeeName: leaveReq.name ?? '',
                            lastLeave: 'Jan 1st 2024',
                            leaveBalance: '15',
                            reason: leaveReq.reason ?? '',
                            pastRequests: null,
                            leaveStatus: leaveReq.status ?? '',
                            upcomingRequests: leaveReq,
                          ),
                        )
                      : FadeInRight(
                          animate: true,
                          child: UpcomingLeavesCard(
                            leaveStatus: leaveReq.status ?? '',
                            ifPastOrUpcoming: true,
                            requestId: leaveReq.id ?? '',
                            imageUrl: leaveReq.profilePicture ?? '',
                            appliedDays:
                                '${_calculateAppliedDays(leaveReq)} Days',
                            date: _formatLeaveDates(leaveReq),
                            employeeName: leaveReq.name ?? '',
                            lastLeave: 'Jan 1st 2024',
                            leaveBalance: '15',
                            reason: leaveReq.reason ?? '',
                            pastRequests: leaveReq,
                            upcomingRequests: null,
                          ),
                        );
                },
              );
            },
          ),
        );
      }
    });
  }
}
