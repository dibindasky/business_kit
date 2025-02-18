import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leave_details_bottom_sheet.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_cancel_model/leave_cancel_model.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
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
import 'package:go_router/go_router.dart';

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
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: RefreshIndicator(
        onRefresh: () async {
          leaveController.upcomingOrPast.value = isUpcoming;
          isUpcoming
              ? leaveController.getUpcomingLeaveRequests()
              : leaveController.getPastLeaveRequests();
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
          } else if (leavesList.isEmpty) {
            return Center(
              child: ErrorRefreshIndicator(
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
                        : leave.status == 'rejected'
                            ? kred
                            : kblack;

                final IconData? satusIcon = leave.status == 'pending'
                    ? Icons.timer_outlined
                    : leave.status == 'approved'
                        ? Icons.check_circle_outline
                        : leave.status == 'rejected'
                            ? Icons.close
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
                        constraints: BoxConstraints(maxHeight: khieght * 0.6),
                        backgroundColor:
                            Theme.of(context).scaffoldBackgroundColor,
                        builder: (BuildContext context) {
                          return LeaveDetailsBottomSheet(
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
                                  Text('Date',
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
                                  Text(
                                    displayDate,
                                    style: Theme.of(context)
                                        .textTheme
                                        .displayMedium
                                        ?.copyWith(fontSize: 12.sp),
                                  ),
                                ],
                              ),
                              adjustHieght(7.h),
                              const Divider(
                                thickness: 1,
                                color: klightgrey,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(right: 5),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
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
                                    Text(
                                      'Apply Days',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall
                                          ?.copyWith(
                                            color: kGreyNormal,
                                          ),
                                    ),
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
                                padding: const EdgeInsets.only(right: 5),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '${leave.leaveCategory?.capitalizeFirst} Leave',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displayMedium
                                          ?.copyWith(fontSize: 12.sp),
                                    ),
                                    Text(
                                      '$appliedDays ${isCustomDates ? "Day" : "Days"}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displayMedium
                                          ?.copyWith(fontSize: 12.sp),
                                    ),
                                    if (leave.status == 'approved')
                                      Text(
                                        'Name',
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

  // /// Shows a confirmation dialog before canceling a leave
  // void showCancelLeaveDialog(
  //     BuildContext context,
  //     LeaveController leaveController,
  //     String leaveId,
  //     String? fromDate,
  //     String? toDate,
  //     List<String>? customDates) {
  //   List<String> allDates = [];
  //   List<String> selectedDates = [];

  //   if (fromDate != null && toDate != null) {
  //     DateTime start = DateTime.parse(fromDate);
  //     DateTime end = DateTime.parse(toDate);
  //     allDates = List.generate(
  //       end.difference(start).inDays + 1,
  //       (index) => DateTimeFormater.formatDateOnly(
  //           start.add(Duration(days: index)).toString()),
  //     );
  //   } else if (customDates != null && customDates.isNotEmpty) {
  //     allDates = customDates
  //         .map((date) => DateTimeFormater.formatDateOnly(date))
  //         .toList();
  //   }

  //   showDialog(
  //     context: context,
  //     builder: (BuildContext dialogContext) {
  //       return StatefulBuilder(
  //         builder: (context, setState) {
  //           return AlertDialog(
  //             backgroundColor: Theme.of(context).scaffoldBackgroundColor,
  //             title: Text(
  //               "Cancel Leave",
  //               style: Theme.of(context)
  //                   .textTheme
  //                   .displaySmall
  //                   ?.copyWith(fontSize: 16.sp),
  //             ),
  //             content: Column(
  //               mainAxisSize: MainAxisSize.min,
  //               children: [
  //                 Text("Select the leave dates you want to cancel",
  //                     style: Theme.of(context).textTheme.displaySmall),
  //                 SizedBox(
  //                   height: 190.h,
  //                   child: ListView.builder(
  //                     shrinkWrap: true,
  //                     itemCount: allDates.length,
  //                     itemBuilder: (context, index) {
  //                       String date = allDates[index];
  //                       bool isSelected = selectedDates.contains(date);

  //                       return Card(
  //                         color: kneon.withOpacity(0.1),
  //                         elevation: 0,
  //                         child: CheckboxListTile(
  //                           title: Text(date,
  //                               style:
  //                                   Theme.of(context).textTheme.displaySmall),
  //                           value: isSelected,
  //                           onChanged: (bool? value) {
  //                             setState(() {
  //                               if (value == true) {
  //                                 selectedDates.add(date);
  //                               } else {
  //                                 selectedDates.remove(date);
  //                               }
  //                             });
  //                           },
  //                         ),
  //                       );
  //                     },
  //                   ),
  //                 ),
  //               ],
  //             ),
  //             actions: [
  //               TextButton(
  //                 onPressed: () => GoRouter.of(dialogContext).pop(),
  //                 child: Text("Cancel",
  //                     style: Theme.of(context)
  //                         .textTheme
  //                         .displaySmall
  //                         ?.copyWith(fontSize: 13.sp, color: kneon)),
  //               ),
  //               TextButton(
  //                 onPressed: () {
  //                   if (selectedDates.isNotEmpty) {
  //                     leaveController.cancelLeaveRequest(
  //                       leaveCancelModel: LeaveCancelModel(
  //                         requestId: leaveId,
  //                         cancelledDates: selectedDates,
  //                       ),
  //                     );
  //                     GoRouter.of(dialogContext).pop();
  //                   } else {
  //                     showCustomToast(
  //                         message: "Please select at least one date.",
  //                         backgroundColor: kred);
  //                   }
  //                 },
  //                 child: Obx(
  //                   () => Text(
  //                     leaveController.isCancellingLeave.value
  //                         ? 'Loading'
  //                         : "Confirm",
  //                     style: Theme.of(context)
  //                         .textTheme
  //                         .displaySmall
  //                         ?.copyWith(fontSize: 13.sp, color: kneon),
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           );
  //         },
  //       );
  //     },
  //   );
  // }

  /// Formats leave date string
  String _formatLeaveDates(leave) {
    String fromDateStr = leave.fromDate ?? '';
    String toDateStr = leave.toDate ?? '';
    List<String> customDates = leave.customDates ?? [];

    if (fromDateStr.isNotEmpty && toDateStr.isNotEmpty) {
      return "${DateTimeFormater.formatDateOnly(fromDateStr)} to ${DateTimeFormater.formatDateOnly(toDateStr)}";
    } else if (customDates.isNotEmpty) {
      return DateTimeFormater.formatDateOnly(customDates.join(", "));
    } else {
      return DateTimeFormater.formatDateOnly(fromDateStr);
    }
  }

  /// Calculates applied days
  int _calculateAppliedDays(leave) {
    if (leave.fromDate != null && leave.toDate != null) {
      return DateTime.parse(leave.toDate)
              .difference(DateTime.parse(leave.fromDate))
              .inDays +
          1;
    } else if (leave.customDates != null) {
      return leave.customDates.length;
    }
    return 1;
  }
}
