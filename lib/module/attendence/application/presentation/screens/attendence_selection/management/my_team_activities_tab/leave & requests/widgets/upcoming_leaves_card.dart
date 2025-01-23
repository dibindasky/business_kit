import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../../../../../core/routes/routes.dart';
import '../../../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../../../utils/constants/constant.dart';

class UpcomingLeavesCard extends StatelessWidget {
  final String imageUrl;
  final String employeeName;
  final String date;
  final String reason;
  final String appliedDays;
  final String leaveBalance;
  final String lastLeave;

  const UpcomingLeavesCard({
    super.key,
    required this.imageUrl,
    required this.employeeName,
    required this.date,
    required this.reason,
    required this.appliedDays,
    required this.leaveBalance,
    required this.lastLeave,
  });

  @override
  Widget build(BuildContext context) {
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
                  children: [
                    CircleAvatar(
                      radius: 23,
                      backgroundColor: klightGreyClr,
                      backgroundImage: AssetImage(
                        imageUrl,
                      ),
                    ),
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
                          adjustHieght(1.h),
                          Text(
                            reason,
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(fontSize: 10),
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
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
                        '$appliedDays Days',
                        style: Theme.of(context)
                            .textTheme
                            .displayMedium
                            ?.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Leave Balance',
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall
                            ?.copyWith(fontSize: 11),
                      ),
                      adjustHieght(6.h),
                      Text(
                        '$leaveBalance Days',
                        style: Theme.of(context)
                            .textTheme
                            .displayMedium
                            ?.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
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
              adjustHieght(6.h),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 7),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    adjustWidth(15.w),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {},
                        child: Container(
                          width: 135.w,
                          height: 33.h,
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: Theme.of(context).colorScheme.primary),
                            borderRadius: kBorderRadius5,
                          ),
                          child: Center(
                            child: Text(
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
                        ),
                      ),
                    ),
                    adjustWidth(15.w),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {},
                        child: Container(
                          width: 135.w,
                          height: 33.h,
                          decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              borderRadius: kBorderRadius5),
                          child: Center(
                            child: Text(
                              'Approve',
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                          ),
                        ),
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
