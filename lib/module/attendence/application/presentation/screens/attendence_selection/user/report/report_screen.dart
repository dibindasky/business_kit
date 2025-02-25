import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/report/report_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/report/widgets/report_appbar.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/report/widgets/report_card.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/report/widgets/report_searchbar.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../../../core/routes/routes.dart';

class AttendenceReportScreen extends StatelessWidget {
  const AttendenceReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reportController = Get.find<ReportController>();
    return Scaffold(
        body: SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 0),
          child:
              //  reportController.pendingreportList.isEmpty||reportController.resolvedreportList.isEmpty?
              // Center(child: Text('No data',style: Theme.of(context).textTheme.titleMedium,)):
              Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              adjustHieght(10.h),
              const AttendenceReportAppbar(
                title: 'Report',
              ),
              adjustHieght(15.h),
              const AttendenceReportSearchbar(),
              adjustHieght(15.h),
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Text(
                  'Raise new report',
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall
                      ?.copyWith(fontSize: 14.sp),
                ),
              ),
              adjustHieght(15.h),
              SizedBox(
                height: 110.h,
                child: Obx(() {
                  if (reportController.pendingReportLoading.value) {
                    return ShimmerLoader(
                      scrollDirection: Axis.horizontal,
                      itemCount: 3,
                      width: 200.w,
                      height: 90,
                      seprator: kWidth10,
                    );
                  } else if (reportController.pendingreportList.isEmpty) {
                    return Center(
                      child: Text('No Pending Reports',
                          style: Theme.of(context).textTheme.titleMedium),
                    );
                  }
                  return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: reportController.pendingreportList.length,
                      itemBuilder: (context, index) {
                        final pendingReport =
                            reportController.pendingreportList[index];
                        return ReportCard(
                          onTap: () {
                            GoRouter.of(context)
                                .pushNamed(Routes.attendenceReportHistory);
                            reportController.fetchReportDetail(
                                caseId: pendingReport.id ?? '',
                                model: pendingReport);
                          },
                          color: kgreen.withOpacity(0.2),
                          title1:
                              pendingReport.reportAbout ?? 'Questions about',
                          status: pendingReport.status ?? 'How to Invest',
                          department: pendingReport.department ?? '',
                          name: pendingReport.name ?? '',
                          date: pendingReport.reportedAt,
                          icon: Icons.priority_high,
                          iconColor: kDarkRed,
                          textColor: kblack,
                        );
                      });
                }),
              ),
              adjustHieght(15.h),
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Text('Report History',
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(fontSize: 14.sp)),
              ),
              adjustHieght(15.h),
              Obx(() {
                if (reportController.resolvedeportLoading.value) {
                  return ShimmerLoader(
                    itemCount: 3,
                    width: 320.w,
                    height: 75.h,
                    seprator: kHeight10,
                  );
                } else if (reportController.resolvedreportList.isEmpty) {
                  return Center(
                    child: Text('No Resolved Reports',
                        style: Theme.of(context).textTheme.titleMedium),
                  );
                }
                return ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => kHeight5,
                  itemCount: reportController.resolvedreportList.length,
                  itemBuilder: (context, index) {
                    final resovledData =
                        reportController.resolvedreportList[index];
                    return FadeIn(
                      animate: true,
                      child: Card(
                        elevation: 0,
                        child: GestureDetector(
                          onTap: () {
                            GoRouter.of(context)
                                .pushNamed(Routes.attendenceReportHistory);
                            reportController.fetchReportDetail(
                                caseId: resovledData.id ?? '',
                                model: resovledData);
                          },
                          child: Container(
                            width: double.infinity.w,
                            height: 100.h,
                            decoration:
                                BoxDecoration(borderRadius: kBorderRadius10),
                            child: Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(resovledData.reportAbout ?? '',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displayMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.w200)),
                                  adjustHieght(5.h),
                                  (resovledData.name != null)
                                      ? Text(resovledData.name ?? '',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displayMedium
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w200))
                                      : const SizedBox(),
                                  (resovledData.name != null)
                                      ? adjustHieght(5.h)
                                      : const SizedBox(),
                                  Text(
                                    resovledData.department ?? '',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(color: kGreyDark),
                                  ),
                                  adjustHieght(5.h),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        resovledData.reportedAt ?? '',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(color: kGreyDark),
                                      ),
                                      Text(
                                        resovledData.status == "resolved"
                                            ? 'resolved'
                                            : 'pending',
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
                      ),
                    );
                  },
                );
              })
            ],
          ),
        ),
      ),
    ));
  }
}
