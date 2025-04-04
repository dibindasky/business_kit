import 'package:bizkit/module/attendence/application/controller/ticket/ticket_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/show_dialogue/dailog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class AttendenceReportHistoryAppBar extends StatelessWidget {
  final String title;
  const AttendenceReportHistoryAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final reportController = Get.find<TicketController>();
    return Obx(() => Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      adjustWidth(10),
                      GestureDetector(
                        onTap: () {
                          GoRouter.of(context).pop(context);
                        },
                        child: CircleAvatar(
                          backgroundColor:
                              Theme.of(context).colorScheme.onPrimary,
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            size: 18.sp,
                            color: Theme.of(context).colorScheme.onTertiary,
                          ),
                        ),
                      ),
                      adjustWidth(10.w),
                      Expanded(
                        child: Text(
                          reportController.reportDetail.value.reportAbout ??
                              'Report History',
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                      ),
                    ],
                  ),
                ),
                reportController.reportResolveLoading.value
                    ? const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: SizedBox(),
                      )
                    : !reportController.fromAdmin
                        ? PopupMenuButton(
                            itemBuilder: (context) => [
                                  PopupMenuItem(
                                    onTap: () {
                                      showConfirmationDialog(
                                        title: reportController.reportDetail
                                                    .value.status ==
                                                'pending'
                                            ? 'Resolve Report'
                                            : 'Re Open Report',
                                        actionButton: reportController
                                                    .reportDetail
                                                    .value
                                                    .status ==
                                                'pending'
                                            ? 'Resolve'
                                            : 'Re Open',
                                        heading: reportController.reportDetail
                                                    .value.status ==
                                                'pending'
                                            ? 'Are you sure you want to Resolve this Report?'
                                            : 'Are you sure you want to Re Open this Report?',
                                        context,
                                        onPressed: () {
                                          reportController.reportDetail.value
                                                      .status ==
                                                  'pending'
                                              ? reportController.reportResolve()
                                              : reportController.reportResolve(
                                                  reOpen: true);
                                        },
                                      );
                                    },
                                    value: 1,
                                    child: Text(reportController
                                                .reportDetail.value.status ==
                                            'pending'
                                        ? "Resolve"
                                        : "Re Open"),
                                  ),
                                  // PopupMenuItem(
                                  //   value: 2,
                                  //   child: Text(reportController.reportDetail.value.status == 'pending'?'Pending':'Resolved'),
                                  // ),
                                ])
                        : const SizedBox()
              ],
            ),
            kHeight10,
            Obx(() => reportController.reportResolveLoading.value
                ? const LinearProgressIndicator(
                    minHeight: 3,
                    backgroundColor: kGrayLight,
                    color: kneon,
                  )
                : SizedBox()),
          ],
        ));
  }
}
