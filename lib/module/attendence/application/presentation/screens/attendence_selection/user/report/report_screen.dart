import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/report/widgets/report_appbar.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/report/widgets/report_card.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/report/widgets/report_searchbar.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../core/routes/routes.dart';

class AttendenceReportScreen extends StatelessWidget {
  const AttendenceReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AttendenceReportAppbar(
                title: 'Report',
              ),
              adjustHieght(20.h),
              const AttendenceReportSearchbar(),
              adjustHieght(25.h),
              Text(
                'Raise new report',
                style: Theme.of(context)
                    .textTheme
                    .displaySmall
                    ?.copyWith(fontSize: 14.sp),
              ),
              adjustHieght(15.h),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: FadeIn(
                  animate: true,
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          GoRouter.of(context)
                              .pushNamed(Routes.attendenceCreateNewReport);
                        },
                        child: const ReportCard(
                          title1: '',
                          color: kblack,
                          title2: 'New Report',
                          icon: null,
                          textColor: kblack,
                        ),
                      ),
                      adjustWidth(10.w),
                      ReportCard(
                        color: kgreen.withOpacity(0.2),
                        title1: 'Questions about',
                        title2: 'How to Invest',
                        icon: Icons.settings,
                        iconColor: kgreen,
                        textColor: kblack,
                      ),
                      adjustWidth(10.w),
                      ReportCard(
                        textColor: kblack,
                        color: kred.withOpacity(0.2),
                        title2: 'Payments',
                        title1: 'Questions about',
                        icon: Icons.payment,
                        iconColor: kred,
                      ),
                      adjustWidth(10.w),
                    ],
                  ),
                ),
              ),
              adjustHieght(20.h),
              Text('Report History',
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall
                      ?.copyWith(fontSize: 14.sp)),
              adjustHieght(15.h),
              SizedBox(
                  height: 340.h,
                  child: ListView.separated(
                    separatorBuilder: (context, index) => kHeight5,
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return FadeInRight(
                        animate: true,
                        child: Card(
                          elevation: 0,
                          child: Container(
                            width: 320.w,
                            height: 75.h,
                            decoration:
                                BoxDecoration(borderRadius: kBorderRadius10),
                            child: Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                      "Lorem Ipsum has been the industry's standard dummy text?",
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall),
                                  adjustHieght(10.h),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        '22-06-24 ',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium
                                            ?.copyWith(fontSize: 12.sp),
                                      ),
                                      Text(
                                        'Resolved',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium
                                            ?.copyWith(
                                                fontSize: 12.sp, color: kneon),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ))
            ],
          ),
        ),
      ),
    ));
  }
}
