import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/ticket/ticket_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/ticket/widgets/ticket_appbar.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/ticket/widgets/ticket_card.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/department_report_model/department.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../../../core/routes/routes.dart';

class AttendenceReportScreen extends StatelessWidget {
  const AttendenceReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reportController = Get.find<TicketController>();
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            reportController.fetchPendingReportList();
            reportController.fetchResolvedReportList();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14.0, vertical: 0),
              child: Obx(
                () => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    adjustHieght(10.h),
                    const AttendenceTicketAppbar(
                      title: 'Ticket',
                    ),
                    // adjustHieght(15.h),
                    // const AttendenceReportSearchbar(),
                    adjustHieght(10.h),
                    // pending report
                    Row(
                      children: [
                        Expanded(
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 5),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  'Pending Tickets',
                                  textAlign: TextAlign.start,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(fontSize: 14.sp),
                                ),
                              ),
                            ),
                          ),
                        ),
                        adjustWidth(5.h),
                        if (reportController.fromAdmin)
                          Expanded(
                            child: Container(
                                // width: 200.w,
                                height: 40.h,
                                decoration: BoxDecoration(
                                    color: knill,
                                    borderRadius: kBorderRadius10,
                                    border: Border.all(
                                        color:
                                            //  reportController
                                            //             .departmentErrorCheckk
                                            //             .value &&
                                            //         (reportController
                                            //                 .selectedPendingDepartment
                                            //                 .value
                                            //                 .id
                                            //                 ?.isEmpty ??
                                            //             true)
                                            //     ? kred
                                            //     :
                                            kGreyNormal.withOpacity(0.4))),
                                child: Obx(() {
                                  return DropdownButtonHideUnderline(
                                    child: DropdownButton<Department>(
                                      isExpanded: true,
                                      icon: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15),
                                        child: reportController
                                                .departmentReportLoading.value
                                            ? const SizedBox(
                                                height: 20,
                                                width: 20,
                                                child:
                                                    CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                ))
                                            : reportController
                                                        .selectedPendingDepartment
                                                        .value
                                                        .department !=
                                                    null
                                                ? InkWell(
                                                    onTap: () {
                                                      reportController
                                                          .selectedPendingDepartment
                                                          .value = Department();
                                                      reportController
                                                          .fetchPendingReportList();
                                                    },
                                                    child:
                                                        const Icon(Icons.close),
                                                  )
                                                : const Icon(Icons
                                                    .keyboard_arrow_down_rounded),
                                      ),
                                      hint: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 17),
                                        child: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(
                                            reportController
                                                    .selectedPendingDepartment
                                                    .value
                                                    .department ??
                                                'Department',
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall,
                                          ),
                                        ),
                                      ),
                                      items: reportController.departmentReport
                                              .value.departments
                                              ?.map<
                                                      DropdownMenuItem<
                                                          Department>>(
                                                  (Department dept) {
                                            return DropdownMenuItem<Department>(
                                              value:
                                                  dept, // Extract department name
                                              child: Text(
                                                dept.department ?? '',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall,
                                              ),
                                            );
                                          }).toList() ??
                                          [],
                                      onChanged: (Department? value) {
                                        if (value != null) {
                                          reportController
                                              .selectedPendingDepartment
                                              .value = value;
                                          reportController
                                              .fetchPendingReportList();
                                        }
                                      },
                                    ),
                                  );
                                })),
                          )
                      ],
                    ),
                    reportController.pendingreportList.isEmpty &&
                            !reportController.pendingReportLoading.value
                        ? const SizedBox()
                        : adjustHieght(10.h),
                    reportController.pendingreportList.isEmpty &&
                            !reportController.pendingReportLoading.value
                        ? Padding(
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            child: Center(
                              child: Text(
                                reportController.selectedPendingDepartment.value
                                            .department ==
                                        null
                                    ? 'No Pending Report Found'
                                    : 'There is no pending report in ${reportController.selectedPendingDepartment.value.department}',
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(
                                        fontSize: 13, color: kGreyNormal),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          )
                        : SizedBox(
                            width: double.infinity,
                            child: Obx(
                              () => reportController.pendingReportLoading.value
                                  ? SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: List.generate(
                                          4,
                                          (index) => Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              ShimmerLoaderTile(
                                                height: 150.h,
                                                width: 240.h,
                                              ),
                                              adjustWidth(10.w),
                                            ],
                                          ),
                                        ),
                                      ),
                                    )
                                  : reportController.pendingErrorCheck.value
                                      ? Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Center(
                                                child: Text(
                                              errorMessage,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall
                                                  ?.copyWith(fontSize: 13),
                                              textAlign: TextAlign.center,
                                            )),
                                            adjustHieght(10.h),
                                            Center(
                                              child: EventButton(
                                                textColr: Get.isDarkMode
                                                    ? kblack
                                                    : kwhite,
                                                color: LinearGradient(
                                                    colors: Get.isDarkMode
                                                        ? [kblack, kblack]
                                                        : [kblack, kblack]),
                                                text: 'Try Again',
                                                onTap: () {
                                                  reportController
                                                      .fetchPendingReportList();
                                                },
                                              ),
                                            ),
                                          ],
                                        )
                                      : SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          padding: EdgeInsets.zero,
                                          child: Row(
                                            // mainAxisSize: MainAxisSize.min,
                                            children: List.generate(
                                                reportController
                                                    .pendingreportList
                                                    .length, (index) {
                                              final pendingReport =
                                                  reportController
                                                      .pendingreportList[index];
                                              return TicketCard(
                                                onTap: () {
                                                  GoRouter.of(context)
                                                      .pushNamed(Routes
                                                          .attendenceReportHistory);
                                                  reportController
                                                      .fetchReportDetail(
                                                          caseId: pendingReport
                                                                  .id ??
                                                              '',
                                                          model: pendingReport);
                                                  reportController.fromAdmin
                                                      ? pendingReport
                                                              .responderViewed =
                                                          false
                                                      : pendingReport
                                                              .reporterViewed =
                                                          false;
                                                },
                                                read: reportController.fromAdmin
                                                    ? pendingReport
                                                        .responderViewed
                                                    : pendingReport
                                                        .reporterViewed,
                                                color: kneon.withOpacity(0.2),
                                                title1:
                                                    pendingReport.reportAbout ??
                                                        '',
                                                status:
                                                    pendingReport.status ?? '',
                                                department:
                                                    pendingReport.department ??
                                                        '',
                                                name: pendingReport.name ?? '',
                                                date: pendingReport.reportedAt,
                                                icon: Icons.priority_high,
                                                iconColor: kDarkRed,
                                                textColor: kblack,
                                              );
                                            }),
                                          ),
                                        ),
                            ),
                          ),
                    adjustHieght(10.h),
                    // report history
                    Row(
                      children: [
                        Expanded(
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 5),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text('Ticket History',
                                    textAlign: TextAlign.start,
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(fontSize: 14.sp)),
                              ),
                            ),
                          ),
                        ),
                        // adjustWidth(15),
                        if (reportController.fromAdmin)
                          Expanded(
                            child: Container(
                                // width: 200.w,
                                height: 40.h,
                                decoration: BoxDecoration(
                                    color: knill,
                                    borderRadius: kBorderRadius10,
                                    border: Border.all(
                                        color: kGreyNormal.withOpacity(0.4))),
                                child: Obx(() {
                                  return DropdownButtonHideUnderline(
                                    child: DropdownButton<Department>(
                                      isExpanded: true,
                                      icon: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15),
                                        child: reportController
                                                .departmentReportLoading.value
                                            ? const SizedBox(
                                                height: 20,
                                                width: 20,
                                                child:
                                                    CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                ))
                                            : reportController
                                                        .selectedResolvedDepartment
                                                        .value
                                                        .department !=
                                                    null
                                                ? InkWell(
                                                    onTap: () {
                                                      reportController
                                                          .selectedResolvedDepartment
                                                          .value = Department();
                                                      reportController
                                                          .fetchResolvedReportList();
                                                    },
                                                    child:
                                                        const Icon(Icons.close),
                                                  )
                                                : const Icon(Icons
                                                    .keyboard_arrow_down_rounded),
                                      ),
                                      hint: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 17),
                                        child: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(
                                            reportController
                                                    .selectedResolvedDepartment
                                                    .value
                                                    .department ??
                                                'Department',
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall,
                                          ),
                                        ),
                                      ),
                                      items: reportController.departmentReport
                                              .value.departments
                                              ?.map<
                                                      DropdownMenuItem<
                                                          Department>>(
                                                  (Department dept) {
                                            return DropdownMenuItem<Department>(
                                              value:
                                                  dept, // Extract department name
                                              child: Text(
                                                dept.department ?? '',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall,
                                              ),
                                            );
                                          }).toList() ??
                                          [],
                                      onChanged: (Department? value) {
                                        if (value != null) {
                                          reportController
                                              .selectedResolvedDepartment
                                              .value = value;
                                          reportController
                                              .fetchResolvedReportList();
                                        }
                                      },
                                    ),
                                  );
                                })),
                          ),
                      ],
                    ),
                    adjustHieght(10.h),
                    Obx(
                      () => reportController.resolvedeportLoading.value
                          ? ShimmerLoader(
                              itemCount: 3,
                              width: 320.w,
                              height: 75.h,
                              seprator: kHeight10,
                            )
                          : reportController.resolvedreportList.isEmpty
                              ? ErrorRefreshIndicator(
                                  refreshOrTryAgain:
                                      !reportController.resolveErrorCheck.value,
                                  onRefresh: () {
                                    reportController.fetchResolvedReportList(
                                        refresh: true);
                                  },
                                  errorMessage:
                                      reportController.resolveErrorCheck.value
                                          ? 'Try Again'
                                          : 'There is no resolved report',
                                  image: emptyNodata2,
                                  shrinkWrap: true,
                                )
                              : ListView.separated(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  separatorBuilder: (context, index) =>
                                      kHeight5,
                                  itemCount: reportController
                                      .resolvedreportList.length,
                                  itemBuilder: (context, index) {
                                    final resovledData = reportController
                                        .resolvedreportList[index];
                                    return FadeIn(
                                      animate: true,
                                      child: Card(
                                        elevation: 0,
                                        child: GestureDetector(
                                          onTap: () {
                                            GoRouter.of(context).pushNamed(
                                                Routes.attendenceReportHistory);
                                            reportController.fetchReportDetail(
                                                caseId: resovledData.id ?? '',
                                                model: resovledData);
                                          },
                                          child: Container(
                                            width: double.infinity.w,
                                            decoration: BoxDecoration(
                                                borderRadius: kBorderRadius10),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets.all(
                                                      15.0),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Text(
                                                        resovledData
                                                                .reportAbout ??
                                                            '',
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .titleMedium
                                                            ?.copyWith(
                                                                color: kblack,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                      ),
                                                      adjustHieght(5.h),
                                                      (resovledData.name !=
                                                              null)
                                                          ? Text(
                                                              resovledData
                                                                      .name ??
                                                                  '',
                                                              style: Theme.of(
                                                                      context)
                                                                  .textTheme
                                                                  .displayMedium
                                                                  ?.copyWith(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w200))
                                                          : const SizedBox(),
                                                      (resovledData.name !=
                                                              null)
                                                          ? adjustHieght(5.h)
                                                          : const SizedBox(),
                                                      Text(
                                                        resovledData
                                                                .department ??
                                                            '',
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .displaySmall
                                                            ?.copyWith(
                                                                color:
                                                                    kGreyDark),
                                                      ),
                                                      adjustHieght(5.h),
                                                      Text(
                                                        resovledData
                                                                .reportedAt ??
                                                            '',
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .displaySmall
                                                            ?.copyWith(
                                                                color:
                                                                    kGreyDark),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 5.h),
                                                  decoration: const BoxDecoration(
                                                      color: kneon,
                                                      borderRadius:
                                                          BorderRadius.only(
                                                              bottomRight:
                                                                  Radius
                                                                      .circular(
                                                                          10),
                                                              bottomLeft: Radius
                                                                  .circular(
                                                                      10))),
                                                  child: Center(
                                                    child: Text(
                                                      resovledData.status ==
                                                              "resolved"
                                                          ? 'Resolved'
                                                          : 'Pending',
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .displaySmall
                                                          ?.copyWith(
                                                              fontSize: 15.sp,
                                                              color: kwhite),
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
