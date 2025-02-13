import 'package:bizkit/module/attendence/domain/model/leaves/leave_approve_or_reject/leave_approve_or_reject.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/show_dialogue/dailog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../../../../../core/routes/routes.dart';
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
  final String requestId;

  const UpcomingLeavesCard({
    super.key,
    required this.imageUrl,
    required this.employeeName,
    required this.date,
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
        GoRouter.of(context)
            .pushNamed(Routes.attendenceMsLeaveRequestDetailedView);
      },
      child: Card(
        elevation: 0,
        child: Container(
          width: 320.w,
          height: 185.h,
          margin: const EdgeInsets.symmetric(horizontal: 1),
          decoration: BoxDecoration(
            borderRadius: kBorderRadius15,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Row(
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
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: kblack,
                                  fontSize: 20.sp,
                                )),
                      ),
                    ),
                    adjustWidth(4.w),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            employeeName,
                            style: Theme.of(context)
                                .textTheme
                                .displayMedium
                                ?.copyWith(fontSize: 13),
                          ),
                          adjustHieght(3.h),
                          Text(
                            date,
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(fontSize: 10),
                          ),
                          adjustHieght(4.h),
                          ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: 230.w,
                              maxHeight: 32.h,
                            ),
                            child: Text(
                              maxLines: 2,
                              softWrap: true,
                              reason,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(fontSize: 10.sp),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Divider(
                  color: kgrey.withOpacity(0.2),
                  height: 1,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Applied Days',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(fontSize: 11),
                        ),
                        adjustHieght(6.h),
                        Text(
                          appliedDays,
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium
                              ?.copyWith(fontSize: 12),
                        ),
                      ],
                    ),
                    // Column(
                    //   crossAxisAlignment: CrossAxisAlignment.start,
                    //   children: [
                    //     // Text(
                    //     //   'Leave Balance',
                    //     //   style: Theme.of(context)
                    //     //       .textTheme
                    //     //       .displaySmall
                    //     //       ?.copyWith(fontSize: 11),
                    //     // ),
                    //     // adjustHieght(6.h),
                    //     // Text(
                    //     //   '$leaveBalance Days',
                    //     //   style: Theme.of(context)
                    //     //       .textTheme
                    //     //       .displayMedium
                    //     //       ?.copyWith(fontSize: 12),
                    //     // ),
                    //   ],
                    // ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Last Leave',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(fontSize: 11),
                        ),
                        adjustHieght(6.h),
                        Text(
                          lastLeave,
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium
                              ?.copyWith(fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              adjustHieght(6.h),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 7),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    adjustWidth(15.w),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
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
                        },
                        child: Obx(() => Container(
                              width: 135.w,
                              height: 33.h,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: leaveController.leaveDeclineLoading
                                          .contains(requestId)
                                      ? Theme.of(context).colorScheme.onTertiary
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
                                                    .primary),
                                      ),
                              ),
                            )),
                      ),
                    ),
                    adjustWidth(15.w),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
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
                        },
                        child: Obx(() => Container(
                              width: 135.w,
                              height: 33.h,
                              decoration: BoxDecoration(
                                  color: leaveController.leaveApproveLoading
                                          .contains(requestId)
                                      ? Theme.of(context).colorScheme.onTertiary
                                      : Theme.of(context).colorScheme.primary,
                                  borderRadius: kBorderRadius5),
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
                                            .displaySmall,
                                      ),
                              ),
                            )),
                      ),
                    ),
                    adjustWidth(15.w),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
