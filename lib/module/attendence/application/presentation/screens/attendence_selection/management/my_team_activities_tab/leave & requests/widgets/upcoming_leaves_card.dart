import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_approve_or_reject/leave_approve_or_reject.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/request.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/show_dialogue/dailog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../../../utils/constants/constant.dart';
import '../../../../../../../controller/leave/leave_controller.dart';

class UpcomingLeavesCard extends StatelessWidget {
  final String imageUrl;
  final String employeeName;
  final String date;
  final String reason;
  final String appliedDays;
  final String leaveBalance;
  final String lastLeave;
  final String leaveStatus;
  final String requestId;
  final bool ifPastOrUpcoming;
  final Request? pastRequests;
  final Request? upcomingRequests;

  const UpcomingLeavesCard({
    super.key,
    required this.imageUrl,
    this.pastRequests,
    this.upcomingRequests,
    this.ifPastOrUpcoming = false,
    required this.employeeName,
    required this.date,
    required this.leaveStatus,
    required this.reason,
    required this.appliedDays,
    required this.leaveBalance,
    required this.lastLeave,
    required this.requestId,
  });

  @override
  Widget build(BuildContext context) {
    final LeaveController leaveController = Get.find<LeaveController>();

    return GestureDetector(
      onTap: () {
        GoRouter.of(context).pushNamed(
            Routes.attendenceMsLeaveRequestDetailedView,
            extra: ifPastOrUpcoming ? pastRequests : upcomingRequests);
      },
      child: Card(
        elevation: 0,
        child: Container(
          width: 320.w,
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
          decoration: BoxDecoration(
            borderRadius: kBorderRadius15,
          ),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 23,
                    backgroundColor: kneon.withOpacity(0.2),
                    child: NetworkImageWithLoader(
                      radius: 50,
                      imageUrl,
                      errorWidget: Text(
                        employeeName.substring(0, 2).toUpperCase(),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: kblack,
                              fontSize: 20.sp,
                            ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          employeeName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium
                              ?.copyWith(fontSize: 13),
                        ),
                        SizedBox(height: 3.h),
                        Text(
                          date,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(fontSize: 10),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          reason,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          softWrap: true,
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(fontSize: 10.sp),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8.w),
                  // Column(
                  //   crossAxisAlignment: CrossAxisAlignment.end,
                  //   children: [
                  //     Text(
                  //       'Applied Days',
                  //       style: Theme.of(context)
                  //           .textTheme
                  //           .displaySmall
                  //           ?.copyWith(fontSize: 11),
                  //     ),
                  //     SizedBox(height: 6.h),
                  //     Text(
                  //       appliedDays,
                  //       style: Theme.of(context)
                  //           .textTheme
                  //           .displayMedium
                  //           ?.copyWith(fontSize: 12),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
              Divider(color: kgrey.withOpacity(0.2), height: 10.h),
              SizedBox(height: 6.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Leave Type',
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall
                            ?.copyWith(fontSize: 11.sp, color: kGreyNormal),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        '${!ifPastOrUpcoming ? upcomingRequests?.leaveCategory?.capitalizeFirst : upcomingRequests?.leaveCategory?.capitalizeFirst}',
                        style: Theme.of(context)
                            .textTheme
                            .displayMedium
                            ?.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                  if (leaveStatus == 'approved') const Spacer(),
                  if (leaveStatus == 'rejected') const Spacer(),
                  Column(
                    crossAxisAlignment:
                        (leaveStatus == 'approved' || leaveStatus == 'rejected')
                            ? CrossAxisAlignment.center
                            : CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Applied Days',
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall
                            ?.copyWith(fontSize: 11.sp, color: kGreyNormal),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        appliedDays,
                        style: Theme.of(context)
                            .textTheme
                            .displayMedium
                            ?.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                  if (leaveStatus == 'rejected') const Spacer(),
                  if (leaveStatus == 'rejected')
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Rejected By',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(fontSize: 11.sp, color: kGreyNormal),
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          ifPastOrUpcoming
                              ? pastRequests?.rejectedByUserName ?? ''
                              : upcomingRequests?.rejectedByUserName ?? '',
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium
                              ?.copyWith(fontSize: 12),
                        ),
                      ],
                    ),
                  if (leaveStatus == 'approved') const Spacer(),
                  if (leaveStatus == 'approved')
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Approved By',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(fontSize: 11.sp, color: kGreyNormal),
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          overflow: TextOverflow.ellipsis,
                          ifPastOrUpcoming
                              ? pastRequests?.approvedByUserName ?? ''
                              : upcomingRequests?.approvedByUserName ?? '',
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium
                              ?.copyWith(fontSize: 12),
                        ),
                      ],
                    ),
                ],
              ),
              SizedBox(height: 10.h),
              if (leaveStatus == 'rejected')
                Container(
                  height: 33.h,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color:
                          Theme.of(context).colorScheme.error.withOpacity(0.5),
                    ),
                    borderRadius: kBorderRadius5,
                    // color: Theme.of(context).colorScheme.error.withOpacity(0.1),
                  ),
                  child: Center(
                    child: Text(
                      'Rejected',
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            color: Theme.of(context)
                                .colorScheme
                                .error
                                .withOpacity(0.6),
                          ),
                    ),
                  ),
                )
              else
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    if (leaveStatus != 'approved')
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            if (leaveController.leaveApproveLoading
                                .contains(requestId)) {
                              return;
                            } else {
                              showConfirmationDialog(
                                title: 'Decline Leave',
                                actionButton: 'Decline',
                                heading:
                                    'Are you sure you want to decline this leave request?',
                                context,
                                onPressed: () {
                                  leaveController.leaveApproveOrDecline(
                                    leaveApproveOrReject: LeaveApproveOrReject(
                                      requestId: requestId,
                                      status: 'rejected',
                                    ),
                                  );
                                },
                              );
                            }
                          },
                          child: Obx(
                            () {
                              return Container(
                                height: 33.h,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: leaveController.leaveDeclineLoading
                                            .contains(requestId)
                                        ? Theme.of(context)
                                            .colorScheme
                                            .onTertiary
                                        : Theme.of(context).colorScheme.primary,
                                  ),
                                  borderRadius: kBorderRadius5,
                                ),
                                child: Center(
                                  child: leaveController.leaveDeclineLoading
                                          .contains(requestId)
                                      ? SizedBox(
                                          width: 90.w,
                                          height: 30.h,
                                          child: const LoadingAnimation(),
                                        )
                                      : Text(
                                          'Decline',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(
                                                color: Theme.of(context)
                                                    .colorScheme
                                                    .primary,
                                              ),
                                        ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    if (leaveStatus != 'approved') SizedBox(width: 10.w),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          if (leaveStatus != 'approved') {
                            if (leaveController.leaveDeclineLoading
                                .contains(requestId)) {
                              return;
                            } else {
                              showConfirmationDialog(
                                title: 'Approve Leave',
                                actionButton: 'Approve',
                                heading:
                                    'Are you sure you want to approve this leave request?',
                                context,
                                onPressed: () {
                                  leaveController.leaveApproveOrDecline(
                                    leaveApproveOrReject: LeaveApproveOrReject(
                                      requestId: requestId,
                                      status: 'approved',
                                    ),
                                  );
                                },
                              );
                            }
                          }
                        },
                        child: Obx(
                          () {
                            if (leaveStatus != 'approved') {
                              return Container(
                                height: 33.h,
                                decoration: BoxDecoration(
                                  color: leaveController.leaveApproveLoading
                                          .contains(requestId)
                                      ? Theme.of(context).colorScheme.onTertiary
                                      : Theme.of(context).colorScheme.primary,
                                  borderRadius: kBorderRadius5,
                                ),
                                child: Center(
                                  child: leaveController.leaveApproveLoading
                                          .contains(requestId)
                                      ? SizedBox(
                                          width: 90.w,
                                          height: 30.h,
                                          child: const LoadingAnimation(),
                                        )
                                      : Text(
                                          'Approve',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall,
                                        ),
                                ),
                              );
                            } else {
                              return Container(
                                height: 33.h,
                                decoration: BoxDecoration(
                                  color: leaveController.leaveApproveLoading
                                          .contains(requestId)
                                      ? Theme.of(context).colorScheme.onTertiary
                                      : Theme.of(context).colorScheme.primary,
                                  borderRadius: kBorderRadius5,
                                ),
                                child: Center(
                                  child: Text(
                                    'Approved',
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
