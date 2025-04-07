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

  @override
  Widget build(BuildContext context) {
    final LeaveController leaveController = Get.find<LeaveController>();
    return Expanded(
      child: TabBarView(
        physics: const NeverScrollableScrollPhysics(),
        controller: tabController,
        children: [
          _buildLeaveList(leaveController, true),
          _buildLeaveListUpcoming(leaveController),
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
                  onTap() {
                    leaveController.selectedLeaveRequest.value = leaveReq;
                    showModalBottomSheet(
                        context: context,
                        enableDrag: true,
                        isDismissible: true,
                        showDragHandle: true,
                        isScrollControlled: true,
                        constraints: BoxConstraints(maxHeight: khieght * 0.9),
                        backgroundColor:
                            Theme.of(context).scaffoldBackgroundColor,
                        builder: (context) {
                          return LeaveDetailsBottomSheet(
                            fromManagement: true,
                            leaveId: leaveReq.id ?? '',
                          );
                        });
                  }

                  return isUpcoming
                      ? FadeInLeft(
                          animate: true,
                          child: UpcomingLeavesCard(
                            onTap: onTap,
                            ifPastOrUpcoming: false,
                            requestId: leaveReq.id ?? '',
                            imageUrl: leaveReq.profilePicture ?? '',
                            appliedDays:
                                '${leaveReq.calculateAppliedDays()} Days',
                            date: leaveReq.formatLeaveDates(),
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
                            onTap: onTap,
                            leaveStatus: leaveReq.status ?? '',
                            ifPastOrUpcoming: true,
                            requestId: leaveReq.id ?? '',
                            imageUrl: leaveReq.profilePicture ?? '',
                            appliedDays:
                                '${leaveReq.calculateAppliedDays()} Days',
                            date: leaveReq.formatLeaveDates(),
                            employeeName: leaveReq.name ?? '',
                            lastLeave: 'Jan 1st 2024',
                            leaveBalance: '15',
                            reason: leaveReq.reason ?? '',
                            pastRequests: leaveReq,
                            upcomingRequests: leaveReq,
                            request: leaveReq,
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

  Widget _buildLeaveListUpcoming(LeaveController leaveController) {
    final internetConnectinController =
        Get.find<InternetConnectionController>();
    return Obx(() {
      final isLoading = leaveController.isFetchingPastLeaves.value;
      final leaveRequests = leaveController.pastLeaveRequests;
      final isLoadMore = leaveController.isPastLeavesLoadMore.value;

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
                leaveController.getPastLeaveRequests();
              },
            ),
          ),
        );
      } else if (leaveRequests.isEmpty) {
        return ErrorRefreshIndicator(
          refreshOrTryAgain: leaveController.isFetchingPastLeavesError.value,
          onRefresh: () => leaveController.getPastLeaveRequests(),
          errorMessage: 'No past leave records found',
          image: emptyNodata2,
          shrinkWrap: true,
        );
      } else {
        return RefreshIndicator(
          onRefresh: () async => leaveController.getPastLeaveRequests(),
          child: ListView.builder(
            controller: leaveController.pastLeavesScrollController,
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
                  onTap() {
                    leaveController.selectedLeaveRequest.value = leaveReq;
                    showModalBottomSheet(
                        context: context,
                        enableDrag: true,
                        isDismissible: true,
                        showDragHandle: true,
                        isScrollControlled: true,
                        constraints: BoxConstraints(maxHeight: khieght * 0.9),
                        backgroundColor:
                            Theme.of(context).scaffoldBackgroundColor,
                        builder: (context) {
                          return LeaveDetailsBottomSheet(
                            fromManagement: true,
                            leaveId: leaveReq.id ?? '',
                          );
                        });
                  }

                  return FadeInRight(
                    animate: true,
                    child: UpcomingLeavesCard(
                      onTap: onTap,
                      leaveStatus: leaveReq.status ?? '',
                      ifPastOrUpcoming: true,
                      requestId: leaveReq.id ?? '',
                      imageUrl: leaveReq.profilePicture ?? '',
                      appliedDays: '${leaveReq.calculateAppliedDays()} Days',
                      date: leaveReq.formatLeaveDates(),
                      employeeName: leaveReq.name ?? '',
                      lastLeave: 'Jan 1st 2024',
                      leaveBalance: '15',
                      reason: leaveReq.reason ?? '',
                      pastRequests: leaveReq,
                      upcomingRequests: leaveReq,
                      request: leaveReq,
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
