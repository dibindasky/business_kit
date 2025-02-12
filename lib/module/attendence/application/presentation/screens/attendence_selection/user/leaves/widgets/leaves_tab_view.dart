import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LeavesTabView extends StatelessWidget {
  const LeavesTabView({
    super.key,
    required this.tabController,
  });

  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    final LeaveController leaveController = Get.find<LeaveController>();
    return Expanded(
      child: TabBarView(
        controller: tabController,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: RefreshIndicator(
              onRefresh: () async {},
              child: ListView.separated(
                // controller: leaveController.leavesScrollController,
                separatorBuilder: (context, index) => kHeight5,
                itemCount: 10,
                itemBuilder: (context, index) {
                  return FadeInLeft(
                    animate: true,
                    child: Card(
                      elevation: 0,
                      child: Container(
                        width: 390.w,
                        height: 110.h,
                        decoration: BoxDecoration(
                          borderRadius: kBorderRadius10,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              // mainAxisAlignment: MainAxisAlignment.center,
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
                                    Text(
                                      'Pendings',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall
                                          ?.copyWith(color: kyellow),
                                    ),
                                  ],
                                ),
                                adjustHieght(10.h),
                                Text(
                                  '06 Dec 2023 - 09 Dec 2023',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayMedium
                                      ?.copyWith(fontSize: 12.sp),
                                ),
                                adjustHieght(7.h),
                                Padding(
                                  padding: const EdgeInsets.only(right: 45),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Apply Days',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                      ),
                                      Text(
                                        'Approved by',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                      ),
                                    ],
                                  ),
                                ),
                                adjustHieght(7.h),
                                Padding(
                                  padding: const EdgeInsets.only(right: 45),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        '3 Days',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium
                                            ?.copyWith(fontSize: 12.sp),
                                      ),
                                      Text(
                                        'Arun',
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
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: RefreshIndicator(
              onRefresh: () async {},
              child: ListView.separated(
                separatorBuilder: (context, index) => kHeight5,
                itemCount: 10,
                itemBuilder: (context, index) {
                  return FadeInRight(
                    animate: true,
                    child: Card(
                      elevation: 0,
                      child: Container(
                        width: 390.w,
                        height: 110.h,
                        decoration: BoxDecoration(
                          borderRadius: kBorderRadius10,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              // mainAxisAlignment: MainAxisAlignment.center,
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
                                    Text(
                                      'Approved',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall
                                          ?.copyWith(color: kgreen),
                                    ),
                                  ],
                                ),
                                adjustHieght(10.h),
                                Text(
                                  '06 Dec 2023 - 09 Dec 2023',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayMedium
                                      ?.copyWith(fontSize: 12.sp),
                                ),
                                adjustHieght(7.h),
                                Padding(
                                  padding: const EdgeInsets.only(right: 45),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Apply Days',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                      ),
                                      Text(
                                        'Approved by',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                      ),
                                    ],
                                  ),
                                ),
                                adjustHieght(7.h),
                                Padding(
                                  padding: const EdgeInsets.only(right: 45),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        '3 Days',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium
                                            ?.copyWith(fontSize: 12.sp),
                                      ),
                                      Text(
                                        'Arun',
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
              ),
            ),
          ),
        ],
      ),
    );
  }
}
