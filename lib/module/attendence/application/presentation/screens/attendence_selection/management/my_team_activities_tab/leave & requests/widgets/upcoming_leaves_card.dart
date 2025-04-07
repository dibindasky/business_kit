import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/leaves/widgets/leave_details_bottom_sheet.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_approve_or_reject/leave_approve_or_reject.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/request.dart';
import 'package:bizkit/module/module_manager/application/controller/access/access_controller.dart';
import 'package:bizkit/utils/extensions/string/string_extensions.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/show_dialogue/dailog.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../../../utils/constants/constant.dart';
import '../../../../../../../../../module_manager/application/controller/internet_controller.dart';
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
  final bool showProfilePicture;
  final Request? pastRequests;
  final Request? upcomingRequests;
  final Request? request;
  final VoidCallback? onTap;

  const UpcomingLeavesCard({
    super.key,
    required this.imageUrl,
    this.pastRequests,
    this.upcomingRequests,
    this.request,
    this.ifPastOrUpcoming = false,
    required this.employeeName,
    required this.date,
    required this.leaveStatus,
    required this.reason,
    required this.appliedDays,
    required this.leaveBalance,
    required this.lastLeave,
    required this.requestId,
    this.showProfilePicture = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final LeaveController leaveController = Get.find<LeaveController>();
    final AccessController accessController = Get.find<AccessController>();
    final internetConnectinController =
        Get.find<InternetConnectionController>();
    return GestureDetector(
      onTap: () {
        // GoRouter.of(context).pushNamed(
        //     Routes.attendenceMsLeaveRequestDetailedView,
        //     extra: ifPastOrUpcoming ? pastRequests : upcomingRequests);
        if (onTap != null) {
          onTap!();
        }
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
                  if (showProfilePicture)
                    CircleAvatar(
                      radius: 23,
                      backgroundColor: kneon.withOpacity(0.2),
                      child: NetworkImageWithLoader(
                        radius: 50,
                        imageUrl,
                        errorWidget: Text(
                          employeeName.substring(0, 2).toUpperCase(),
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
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
                        SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: date.split('-').map((e) {
                                return Container(
                                  decoration: BoxDecoration(
                                    color: kgrey.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 5, vertical: 3),
                                  margin: const EdgeInsets.only(
                                    right: 5,
                                  ),
                                  child: Text(
                                    e,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(fontSize: 10),
                                  ),
                                );
                              }).toList(),
                            )),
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
                        request != null
                            ? (request!.leaveCategory?.capitalizeFirst ?? '')
                            : '${!ifPastOrUpcoming ? upcomingRequests?.leaveCategory?.capitalizeFirst : upcomingRequests?.leaveCategory?.capitalizeFirst}',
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
              if (ifPastOrUpcoming ||
                  accessController
                      .accessToLeaveManagementApprovalOrRejection.isFalse ||
                  leaveStatus == 'cancelled')
                Container(
                  height: 33.h,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: (leaveStatus == 'cancelled' || ifPastOrUpcoming)
                          ? kred
                          : knill,
                    ),
                    color: (leaveStatus == 'cancelled' || ifPastOrUpcoming)
                        ? knill
                        : Theme.of(context).primaryColor,
                    borderRadius: kBorderRadius5,
                  ),
                  child: Center(
                    child: Text(
                      leaveStatus.capitalizeFirstChar(),
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            color: (leaveStatus != 'cancelled' &&
                                    !ifPastOrUpcoming)
                                ? kwhite
                                : Theme.of(context)
                                    .colorScheme
                                    .error
                                    .withOpacity(0.6),
                          ),
                    ),
                  ),
                )
              else if (leaveStatus == 'rejected')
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
                            if (internetConnectinController
                                .isConnectedToInternet.value) {
                              if (leaveController.leaveApproveLoading
                                  .contains(requestId)) {
                                return;
                              } else {
                                leaveController.reasonController.clear();
                                declineConfirmationDialog(
                                    actionButton: 'Decline',
                                    context: context,
                                    heading:
                                        'Are you sure you want to decline this leave request?',
                                    onPressed: () {
                                      leaveController.leaveApproveOrDecline(
                                        leaveApproveOrReject:
                                            LeaveApproveOrReject(
                                          requestId: requestId,
                                          status: 'rejected',
                                          rejectedReason: leaveController
                                              .reasonController.text,
                                        ),
                                      );
                                    },
                                    title: 'Decline Leave Request',
                                    reasonController:
                                        leaveController.reasonController);
                              }
                            } else {
                              showCustomToast(
                                message:
                                    'You must be online to decline a leave request. Please check your internet connection.',
                                backgroundColor: kred,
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
                          if (internetConnectinController
                              .isConnectedToInternet.value) {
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
                                      leaveApproveOrReject:
                                          LeaveApproveOrReject(
                                        requestId: requestId,
                                        status: 'approved',
                                      ),
                                    );
                                  },
                                );
                              }
                            }
                          } else {
                            showCustomToast(
                              message:
                                  'You must be online to approve a leave request. Please check your internet connection.',
                              backgroundColor: kred,
                            );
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

void declineConfirmationDialog({
  required BuildContext context,
  required String title,
  required String actionButton,
  required String heading,
  required VoidCallback onPressed,
  TextEditingController? reasonController,
}) {
  reasonController ??= TextEditingController();

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(
          title,
          style: Theme.of(context)
              .textTheme
              .displaySmall
              ?.copyWith(fontSize: 16.sp),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              heading,
              style: Theme.of(context).textTheme.displaySmall,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: reasonController,
              textCapitalization: TextCapitalization.sentences,
              style: Theme.of(context).textTheme.displaySmall,
              decoration: InputDecoration(
                fillColor: knill,
                hintText: 'Enter reason (optional)',
                disabledBorder: OutlineInputBorder(
                    borderRadius: kBorderRadius10,
                    borderSide: const BorderSide(color: kGrayLight)),
                enabledBorder: OutlineInputBorder(
                    borderRadius: kBorderRadius10,
                    borderSide: const BorderSide(color: kGrayLight)),
                border: OutlineInputBorder(
                    borderRadius: kBorderRadius10,
                    borderSide: const BorderSide(color: kGrayLight)),
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: <Widget>[
          Row(
            children: [
              Expanded(
                child: EventButton(
                    outlineBorder: true,
                    textColr: kneon,
                    outlineBorderClr: kneon,
                    text: 'Cancel',
                    onTap: () {
                      GoRouter.of(context).pop(context);
                    }),
              ),
              adjustWidth(5.w),
              Expanded(
                child: EventButton(
                    textColr: kwhite,
                    showGradiant: false,
                    text: actionButton,
                    onTap: () {
                      onPressed();
                      GoRouter.of(context).pop(context);
                    }),
              ),
            ],
          )
        ],
      );
    },
  );
}
