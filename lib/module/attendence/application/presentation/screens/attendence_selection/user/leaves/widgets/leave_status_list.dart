import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LeaveStatusList extends StatelessWidget {
  final LeaveController leaveController = Get.find<LeaveController>();

  LeaveStatusList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (leaveController.isFetchingLeaveStatus.value) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: ShimmerLoader(
            itemCount: 3,
            height: 80.h,
            width: double.infinity,
            seprator: kHeight10,
          ),
        );
      } else if (leaveController.leaveTypes.isEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: ErrorRefreshIndicator(
              onRefresh: () {
                leaveController.getLeaveStatus();
              },
              errorMessage: "No Leave Status found.",
              image: emptyNodata2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
            ),
          ),
        );
      } else {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: ListView.separated(
            separatorBuilder: (context, index) => kHeight5,
            shrinkWrap: true,
            // physics: const NeverScrollableScrollPhysics(),
            itemCount: leaveController.leaveTypes.length,
            itemBuilder: (context, index) {
              var leaveBalance = leaveController
                  .leaveStatus[leaveController.leaveTypes[index]];

              return _buildLeaveCard(
                  leaveController.leaveTypes[index],
                  leaveBalance?.taken ?? 0,
                  leaveBalance?.available ?? 0,
                  context);
            },
          ),
        );
      }
    });
  }

  Widget _buildLeaveCard(
      String leaveType, int taken, int available, BuildContext context) {
    final total = taken + available;
    final progress = total > 0 ? taken / total : 0.0;

    return FadeInUp(
      animate: true,
      child: Card(
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
              gradient: neonNewLinearGradient, borderRadius: kBorderRadius10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${leaveType.capitalizeFirst} Leave',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 14.sp,
                        ),
                  ),
                  const Icon(
                    Icons.event,
                    color: kwhite,
                  )
                ],
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Text(
                    ' Taken : ',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  TweenAnimationBuilder<int>(
                    tween: IntTween(begin: 0, end: taken),
                    duration: const Duration(seconds: 1),
                    builder: (context, value, child) {
                      return Text(
                        '$value',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: 13, overflow: TextOverflow.ellipsis),
                      );
                    },
                  ),
                  Text(
                    ' | Available : ',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  TweenAnimationBuilder<int>(
                    tween: IntTween(begin: 0, end: available),
                    duration: const Duration(seconds: 1),
                    builder: (context, value, child) {
                      return Text(
                        '$value',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: 13, overflow: TextOverflow.ellipsis),
                      );
                    },
                  )
                ],
              ),
              SizedBox(height: 8.h),
              LinearProgressIndicator(
                value: progress,
                backgroundColor: kGreyNormal.withOpacity(0.5),
                valueColor: const AlwaysStoppedAnimation<Color>(kwhite),
                minHeight: 5.h,
                borderRadius: BorderRadius.circular(2.5.r),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
