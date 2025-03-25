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
          child: Column(
            children: [
              // Grid shimmer (2x2)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 5.w,
                  mainAxisSpacing: 0.h,
                  childAspectRatio: 1.6,
                ),
                itemCount: 4, // Show 4 shimmer cards in grid
                itemBuilder: (context, index) {
                  return ShimmerLoader(
                    itemCount: 1,
                    height: 80.h,
                    width: double.infinity,
                    seprator: kHeight10,
                  );
                },
              ),

              // One full-width shimmer at bottom
              ShimmerLoader(
                itemCount: 1,
                height: 60.h,
                width: double.infinity,
                seprator: kHeight10,
              ),
            ],
          ),
        );
      } else if (leaveController.leaveTypes.isEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: ErrorRefreshIndicator(
              refreshOrTryAgain:
                  leaveController.isFetchingLeaveStatusError.value,
              onRefresh: () {
                leaveController.getLeaveStatus();
              },
              errorMessage: "No Leave Status Found.",
              image: emptyNodata2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
            ),
          ),
        );
      } else {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: _buildGridLayout(context),
        );
      }
    });
  }

  Widget _buildGridLayout(BuildContext context) {
    final itemCount = leaveController.leaveTypes.length;
    final isOdd = itemCount % 2 != 0;
    final gridItemCount = isOdd ? itemCount - 1 : itemCount;

    return Column(
      children: [
        // Grid View for pairs of cards
        if (gridItemCount > 0)
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 0.w,
              mainAxisSpacing: 0.h,
              childAspectRatio: 1.6,
            ),
            itemCount: gridItemCount,
            itemBuilder: (context, index) {
              var leaveBalance = leaveController
                  .leaveStatus[leaveController.leaveTypes[index]];
              return _buildLeaveCard(
                leaveController.leaveTypes[index],
                leaveBalance?.taken ?? 0,
                leaveBalance?.available ?? 0,
                context,
                isGridCard: true,
              );
            },
          ),

        // Last card as list item if odd number of items
        if (isOdd) ...[
          SizedBox(height: 2.h),
          _buildLeaveCard(
            leaveController.leaveTypes.last,
            leaveController
                    .leaveStatus[leaveController.leaveTypes.last]?.taken ??
                0,
            leaveController
                    .leaveStatus[leaveController.leaveTypes.last]?.available ??
                0,
            context,
            isGridCard: false,
          ),
        ],
      ],
    );
  }

  Widget _buildLeaveCard(
    String leaveType,
    int taken,
    int available,
    BuildContext context, {
    required bool isGridCard,
  }) {
    final total = available;
    final progress =
        (taken >= total) ? (1.0) : (total > 0 ? (taken / total) : 0.0);

    return FadeInDown(
      animate: true,
      child: Card(
        child: Container(
          padding: EdgeInsets.all(isGridCard ? 12.r : 19.r),
          decoration: BoxDecoration(
            color: kneon,
            borderRadius: kBorderRadius10,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      '${leaveType.capitalizeFirst}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: isGridCard ? 13.sp : 14.sp,
                          ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (!isGridCard)
                    Row(
                      children: [
                        TweenAnimationBuilder<int>(
                          tween: IntTween(begin: 0, end: taken),
                          duration: const Duration(seconds: 1),
                          builder: (context, value, child) {
                            return Text(
                              '$value',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    fontSize: isGridCard ? 12.sp : 14.sp,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                            );
                          },
                        ),
                        Text(
                          ' | ',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontSize: isGridCard ? 11.sp : 13.sp,
                                  ),
                        ),
                        TweenAnimationBuilder<int>(
                          tween: IntTween(begin: 0, end: available),
                          duration: const Duration(seconds: 1),
                          builder: (context, value, child) {
                            return Text(
                              '$value',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    fontSize: isGridCard ? 11.sp : 14.sp,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                            );
                          },
                        )
                      ],
                    )
                ],
              ),
              if (isGridCard)
                Row(
                  children: [
                    TweenAnimationBuilder<int>(
                      tween: IntTween(begin: 0, end: taken),
                      duration: const Duration(seconds: 1),
                      builder: (context, value, child) {
                        return Text(
                          '$value',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontSize: 14.sp,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                        );
                      },
                    ),
                    Text(
                      ' | ',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: 14.sp,
                          ),
                    ),
                    TweenAnimationBuilder<int>(
                      tween: IntTween(begin: 0, end: available),
                      duration: const Duration(seconds: 1),
                      builder: (context, value, child) {
                        return Text(
                          '$value',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontSize: 14.sp,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                        );
                      },
                    )
                  ],
                ),
              SizedBox(height: 8.h),
              LinearProgressIndicator(
                value: progress,
                backgroundColor: kwhite.withOpacity(0.3),
                valueColor: const AlwaysStoppedAnimation<Color>(kwhite),
                minHeight: isGridCard ? 4.h : 5.h,
                borderRadius: BorderRadius.circular(2.5.r),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
