import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leave_details_bottom_sheet.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/request.dart';
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../../../../module_manager/application/controller/internet_controller.dart';

class LeavesTabView extends StatelessWidget {
  const LeavesTabView({super.key, required this.tabController});

  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    final LeaveController leaveController = Get.find<LeaveController>();

    return TabBarView(
      physics: const NeverScrollableScrollPhysics(),
      controller: tabController,
      children: [
        _buildLeaveList(context, leaveController, true),
        _buildLeaveList(context, leaveController, false),
      ],
    );
  }

  /// Helper function to build the leave list (Upcoming & Past)
  Widget _buildLeaveList(
      BuildContext context, LeaveController leaveController, bool isUpcoming) {
    final internetConnectinController =
        Get.find<InternetConnectionController>();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: RefreshIndicator(
        onRefresh: () async {
          leaveController.upcomingOrPast.value = isUpcoming;
          isUpcoming
              ? leaveController.getUpcomingLeaveRequests()
              : leaveController.getPastLeaveRequests();

          await leaveController.getLeaveStatus();
        },
        child: Obx(() {
          final isFetching = isUpcoming
              ? leaveController.isFetchingUpcomingLeaves.value
              : leaveController.isFetchingPastLeaves.value;
          final leavesList = isUpcoming
              ? leaveController.upcomingLeves
              : leaveController.pastLeaves;
          final isLoadMore = isUpcoming
              ? leaveController.isUpcomingLeavesLoadMore.value
              : leaveController.isPastLeavesLoadMore.value;
          final scrollController = isUpcoming
              ? leaveController.upcomingLeavesScrollController
              : leaveController.pastLeavesScrollController;

          if (isFetching) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: ShimmerLoader(
                itemCount: 10,
                height: 120.h,
                width: double.infinity,
                seprator: kHeight5,
              ),
            );
          } else if (!internetConnectinController.isConnectedToInternet.value &&
              leavesList.isEmpty) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: SizedBox(
                    width: 350.w,
                    child: InternetConnectionLostWidget(
                      physics: (!internetConnectinController
                                  .isConnectedToInternet.value &&
                              leavesList.isEmpty)
                          ? const NeverScrollableScrollPhysics()
                          : const AlwaysScrollableScrollPhysics(),
                      onTap: () {
                        isUpcoming
                            ? leaveController.getUpcomingLeaveRequests()
                            : leaveController.getPastLeaveRequests();
                      },
                    ),
                  ),
                ),
              ],
            );
          } else if (leavesList.isEmpty) {
            return Center(
              child: ErrorRefreshIndicator(
                refreshOrTryAgain: isUpcoming
                    ? leaveController.isFetchingUpcomingLeavesError.value
                    : leaveController.isFetchingPastLeavesError.value,
                onRefresh: () {
                  leaveController.upcomingOrPast.value = isUpcoming;
                  isUpcoming
                      ? leaveController.getUpcomingLeaveRequests()
                      : leaveController.getPastLeaveRequests();
                },
                errorMessage: isUpcoming
                    ? "You have no upcoming leave requests."
                    : "No past leave records found.",
                image: emptyNodata2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
              ),
            );
          } else {
            return ListView.separated(
              controller: scrollController,
              separatorBuilder: (context, index) => kHeight5,
              itemCount: leavesList.length + (isLoadMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == leavesList.length && isLoadMore) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: ShimmerLoader(
                      itemCount: 1,
                      height: 90.h,
                      width: double.infinity,
                      seprator: kHeight5,
                    ),
                  );
                }
                final leave = leavesList[index];

                String displayDate = _formatLeaveDates(leave);
                int appliedDays = _calculateAppliedDays(leave);
                bool isCustomDates = leave.customDates?.isNotEmpty ?? false;
                final Color textClr = leave.status == 'pending'
                    ? kyellow
                    : leave.status == 'approved'
                        ? kgreen
                        : leave.status == 'rejected' ||
                                leave.status == 'cancelled'
                            ? kred
                            : kblack;

                final String text = leave.status == 'approved'
                    ? 'Approved By'
                    : leave.status == 'rejected'
                        ? 'Rejected By'
                        : '';

                final IconData? satusIcon = leave.status == 'pending'
                    ? Iconsax.clock
                    : leave.status == 'approved'
                        ? Icons.check_circle_outline
                        : leave.status == 'rejected'
                            ? Icons.highlight_remove_outlined
                            : leave.status == 'cancelled'
                                ? Iconsax.note_remove
                                : null;

                return FadeInLeft(
                  animate: true,
                  child: GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        enableDrag: true,
                        isDismissible: true,
                        showDragHandle: true,
                        isScrollControlled: true,
                        constraints: BoxConstraints(maxHeight: khieght * 0.9),
                        backgroundColor:
                            Theme.of(context).scaffoldBackgroundColor,
                        builder: (BuildContext context) {
                          return LeaveDetailsBottomSheet(
                            text: text,
                            customDates: leave.customDates ?? [],
                            fromDate: leave.fromDate ?? '',
                            toDate: leave.toDate ?? '',
                            leaveId: leave.id ?? '',
                            leave: leave,
                            appliedDays: appliedDays,
                            isCustomDates: isCustomDates,
                            displayDate: displayDate,
                            textClr: textClr,
                          );
                        },
                      );
                    },
                    child: Card(
                      elevation: 0,
                      child: Container(
                        width: 390.w,
                        height: 120.h,
                        decoration:
                            BoxDecoration(borderRadius: kBorderRadius10),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Dates',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall),
                                  // if (isUpcoming)
                                  //   _buildPopupMenu(
                                  //       leaveController,
                                  //       leave.id ?? "",
                                  //       context,
                                  //       leave.customDates ?? [],
                                  //       leave.fromDate ?? '',
                                  //       leave.toDate ?? ''),
                                  Row(
                                    children: [
                                      Icon(
                                        satusIcon,
                                        size: 17,
                                        color: textClr,
                                      ),
                                      adjustWidth(3.w),
                                      Text(
                                        '${leave.status?.capitalizeFirst}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(color: textClr),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              adjustHieght(7.h),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      displayDate,
                                      style: Theme.of(context)
                                          .textTheme
                                          .displayMedium
                                          ?.copyWith(fontSize: 12.sp),
                                    ),
                                  ),
                                ],
                              ),
                              adjustHieght(7.h),
                              const Divider(
                                thickness: 1,
                                color: klightgrey,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(right: 0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      'Leave Type',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall
                                          ?.copyWith(
                                            color: kGreyNormal,
                                          ),
                                    ),
                                    const Spacer(),
                                    Text(
                                      'Apply Days',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall
                                          ?.copyWith(
                                            color: kGreyNormal,
                                          ),
                                    ),
                                    if (leave.status == 'rejected')
                                      const Spacer(),
                                    if (leave.status == 'rejected')
                                      Text(
                                        'Rejected By',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(
                                              color: kGreyNormal,
                                            ),
                                      ),
                                    if (leave.status == 'approved')
                                      const Spacer(),
                                    if (leave.status == 'approved')
                                      Text(
                                        'Approved By',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(
                                              color: kGreyNormal,
                                            ),
                                      ),
                                  ],
                                ),
                              ),
                              adjustHieght(7.h),
                              Padding(
                                padding: const EdgeInsets.only(right: 0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '${leave.leaveCategory?.capitalizeFirst}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displayMedium
                                          ?.copyWith(fontSize: 12.sp),
                                    ),
                                    const Spacer(),
                                    Text(
                                      '$appliedDays ${leave.customDates?.length == 1 ? "Day" : "Days"}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displayMedium
                                          ?.copyWith(fontSize: 12.sp),
                                    ),
                                    if (leave.status == 'rejected')
                                      const Spacer(),
                                    if (leave.status == 'rejected')
                                      Text(
                                        leave.rejectedByUserName ?? '',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium
                                            ?.copyWith(fontSize: 12.sp),
                                      ),
                                    if (leave.status == 'approved')
                                      const Spacer(),
                                    if (leave.status == 'approved')
                                      Text(
                                        leave.approvedByUserName ?? '',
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
        }),
      ),
    );
  }

  /// Builds the PopupMenuButton for cancel leave option
  Widget _buildPopupMenu(
      LeaveController leaveController,
      String leaveId,
      BuildContext context,
      List<String> appliedDates,
      String fromDate,
      String toDate) {
    return PopupMenuButton<String>(
      iconSize: 20,
      onSelected: (String value) {
        if (value == 'cancel') {
          showCancelLeaveDialog(context, leaveController, leaveId, fromDate,
              toDate, appliedDates);
        }
      },
      itemBuilder: (BuildContext context) => [
        PopupMenuItem(
          value: 'cancel',
          child: Text(
            'Cancel Leave',
            style:
                Theme.of(context).textTheme.displaySmall?.copyWith(color: kred),
          ),
        ),
      ],
      icon: const Icon(
        Icons.more_vert,
        color: kblack,
      ),
    );
  }

  /// Formats leave date string
  /// Formats leave date string
  String _formatLeaveDates(Request leave) {
    String fromDateStr = leave.fromDate ?? '';
    String toDateStr = leave.toDate ?? '';
    List<String> customDates = leave.customDates ?? [];

    try {
      if (fromDateStr.isNotEmpty && toDateStr.isNotEmpty) {
        return "${DateTimeFormater.formatDateOnly(fromDateStr)} to ${DateTimeFormater.formatDateOnly(toDateStr)}";
      } else if (customDates.isNotEmpty) {
        // Correctly format each date before joining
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

  /// Calculates applied days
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
}
