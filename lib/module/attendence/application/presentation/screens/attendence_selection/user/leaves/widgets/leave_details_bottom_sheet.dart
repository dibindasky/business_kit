import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_cancel_model/leave_cancel_model.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/request.dart';
import 'package:bizkit/utils/animations/expansion_tile.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/show_dialogue/dailog.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class LeaveDetailsBottomSheet extends StatelessWidget {
  const LeaveDetailsBottomSheet({
    super.key,
    required this.leaveId,
    this.fromManagement = false,
  });

  final bool fromManagement;
  final String leaveId;

  @override
  Widget build(BuildContext context) {
    final LeaveController leaveController = Get.find<LeaveController>();

    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          child: Obx(() {
            final leaveReq = leaveController.selectedLeaveRequest.value;
            final int appliedDays = leaveReq.calculateAppliedDays();
            final String displayDate = leaveReq.formatLeaveDates();
            final Color textClr = leaveReq.status == 'pending'
                ? kyellow
                : leaveReq.status == 'approved'
                    ? kgreen
                    : leaveReq.status == 'rejected' ||
                            leaveReq.status == 'cancelled'
                        ? kred
                        : kblack;
            final String fromDate = leaveReq.fromDate ?? '';
            final String toDate = leaveReq.toDate ?? '';
            final String text = leaveReq.status == 'approved'
                ? 'Approved By'
                : leaveReq.status == 'rejected'
                    ? 'Rejected By'
                    : '';
            final List<String> customDates = leaveReq.customDates ?? [];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                        backgroundColor: kblack,
                        radius: 25,
                        child: NetworkImageWithLoader(
                          radius: 50,
                          leaveReq.profilePicture ?? '',
                          errorWidget: Text(
                            leaveReq.name?.substring(0, 2).toUpperCase() ?? '',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontSize: 16.sp),
                          ),
                        )),
                    adjustWidth(5.w),
                    Expanded(
                      child: Text(
                        " ${leaveReq.name ?? ''} on ${leaveReq.leaveCategory} | $appliedDays ${customDates.length == 1 ? "Day" : "Days"}",
                        // overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall
                            ?.copyWith(fontSize: 14.sp),
                      ),
                    ),
                  ],
                ),
                Divider(
                  thickness: 1,
                  color: kGreyNormal.withOpacity(0.3),
                ),
                adjustHieght(10.h),
                buildInfoRow(
                  Icons.assignment_turned_in,
                  'Leave Type',
                  leaveReq.leaveCategory?.capitalizeFirst ?? '',
                  context,
                ),
                if (customDates.length == 1 ||
                    fromDate.isNotEmpty ||
                    toDate.isNotEmpty)
                  buildInfoRow(
                    Icons.calendar_month,
                    'From',
                    displayDate,
                    context,
                    maxLines: 2,
                  ),
                if (customDates.length > 1) adjustHieght(4.h),
                if (customDates.length > 1)
                  CustomExpansionTileWidget(
                    borderColor: knill,
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: Theme.of(context)
                                .colorScheme
                                .primary
                                .withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.calendar_month,
                            size: 14.w,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        adjustWidth(10.w),
                        Text(
                          'Applied Dates',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(color: kGreyNormal),
                        ),
                        const Spacer(),
                        const Icon(Icons.arrow_drop_down_outlined),
                      ],
                    ),
                    children: [
                      Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: Wrap(
                            spacing: 6.0,
                            runSpacing: 0.0,
                            children: customDates.map((date) {
                              return Chip(
                                label: Text(date,
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(fontSize: 11.sp)),
                                side: BorderSide.none,
                                backgroundColor: kneon.withOpacity(0.2),
                                elevation: 2,
                              );
                            }).toList(),
                          )
                          //  ExpandableViewMoreViewLessContainer(
                          //   collapsedHeight: 80.h,
                          //   buttonColor: kblack,
                          //   buttonTextStyle:
                          //       Theme.of(context).textTheme.displaySmall,
                          //   child: Wrap(
                          //     spacing: 6.0,
                          //     runSpacing: 0.0,
                          //     children: customDates.map((date) {
                          //       return Chip(
                          //         label: Text(date,
                          //             style: Theme.of(context)
                          //                 .textTheme
                          //                 .displaySmall
                          //                 ?.copyWith(fontSize: 11.sp)),
                          //         side: BorderSide.none,
                          //         backgroundColor: kneon.withOpacity(0.2),
                          //         elevation: 2,
                          //       );
                          //     }).toList(),
                          //   ),
                          // ),
                          )
                    ],
                  ),
                if (customDates.length > 1) adjustHieght(4.h),
                buildInfoRow(
                  Icons.timelapse_outlined,
                  'Duration',
                  '$appliedDays ${customDates.length == 1 ? "Day" : "Days"}',
                  context,
                ),
                buildInfoRow(
                  Icons.history,
                  'Applied on',
                  DateTimeFormater.formatTimeAMPMDate(leaveReq.createdAt),
                  context,
                ),
                buildInfoRow(
                  Iconsax.status_up5,
                  'Status',
                  '${leaveReq.status?.toUpperCase()}',
                  context,
                  textcolor: textClr,
                ),
                if (text != '')
                  buildInfoRow(
                    Iconsax.user_tick,
                    text,
                    leaveReq.status == 'approved'
                        ? leaveReq.approvedByUserName ?? ''
                        : leaveReq.status == 'rejected'
                            ? leaveReq.rejectedByUserName ?? ''
                            : '',
                    context,
                  ),
                if (leaveReq.reason != null) adjustHieght(10.h),
                if (leaveReq.reason != null)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    width: double.infinity,
                    decoration: BoxDecoration(
                        border: Border.all(color: kGreyDark, width: 0.3),
                        borderRadius: kBorderRadius10),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Reason for leave request',
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(color: kGreyNormal)),
                          adjustHieght(5.h),
                          Text(leaveReq.reason ?? '',
                              textAlign: TextAlign.start,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 3,
                              style: Theme.of(context).textTheme.displaySmall),
                        ]),
                  ),
                if (leaveReq.status == 'rejected' &&
                    (leaveReq.rejectedReason?.isNotEmpty ?? false))
                  adjustHieght(10.h),
                if (leaveReq.status == 'rejected' &&
                    (leaveReq.rejectedReason?.isNotEmpty ?? false))
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    width: double.infinity,
                    decoration: BoxDecoration(
                        border: Border.all(color: kGreyDark, width: 0.3),
                        borderRadius: kBorderRadius10),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Rejected Reason',
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(color: kGreyNormal)),
                          adjustHieght(5.h),
                          Text(leaveReq.rejectedReason ?? '',
                              textAlign: TextAlign.start,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 3,
                              style: Theme.of(context).textTheme.displaySmall),
                        ]),
                  ),

                // adjustHieght(10.h),
                if (leaveReq.attachments?.isNotEmpty ?? false)
                  Divider(
                    thickness: 1,
                    color: kGreyNormal.withOpacity(0.3),
                  ),
                if (leaveReq.attachments?.isNotEmpty ?? false)
                  adjustHieght(10.h),
                if (leaveReq.attachments?.isNotEmpty ?? false)
                  Text('Leave Attachments',
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(color: kGreyNormal)),
                if (leaveReq.attachments?.isNotEmpty ?? false)
                  SizedBox(
                    height: 60.h,
                    child: ListView.separated(
                      separatorBuilder: (context, index) => kWidth5,
                      scrollDirection: Axis.horizontal,
                      itemCount: leaveReq.attachments!.length,
                      itemBuilder: (context, index) => AspectRatio(
                        aspectRatio: 0.8,
                        child: GestureDetector(
                          onTap: () {
                            openDocument(leaveReq.attachments![index], context,
                                leaveReq.attachments ?? []);
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 5),
                            decoration: BoxDecoration(
                              borderRadius: kBorderRadius10,
                              border: Border.all(color: klightgrey, width: 0.9),
                            ),
                            child: (leaveReq.attachments?[index] ?? '')
                                        .split('.')
                                        .last
                                        .toLowerCase() ==
                                    'pdf'
                                ? Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(Iconsax.document5),
                                      Text(
                                        'PDF',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(
                                              fontSize: 10.sp,
                                              color: kGreyNormal,
                                            ),
                                      ),
                                    ],
                                  )
                                : NetworkImageWithLoader(
                                    leaveReq.attachments?.isEmpty ?? true
                                        ? ''
                                        : leaveReq.attachments?[index] ?? '',
                                    fit: BoxFit.cover,
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ),
                adjustHieght(15.h),
                Obx(() {
                  if (leaveController.selectedLeaveRequest.value
                      .hasLeaveStartDatePassed()) {
                    return adjustHieght(0);
                  }
                  if (!fromManagement &&
                      (leaveController.selectedLeaveRequest.value.status ==
                              'pending' ||
                          leaveController.selectedLeaveRequest.value.status ==
                              'approved')) {
                    return Center(
                      child: FadeInUp(
                        animate: true,
                        child: EventButton(
                            outlineBorder: true,
                            outlineBorderClr: kred.withOpacity(0.7),
                            borderRadius: 5,
                            textColr: kred.withOpacity(0.7),
                            width: double.infinity,
                            text: 'Cancel Leave Request',
                            onTap: () async {
                              /// cancel directly if status is pending,
                              /// custom dates length is 1 and for date range
                              ///
                              /// rmoved the functionality to cancel particular dates form multiple dates
                              /// if needed in future un coment the following condition
                              // if (leaveController
                              //             .selectedLeaveRequest.value.status ==
                              //         'pending' ||
                              //     (customDates.length <= 1 ||
                              //         ((leaveController.selectedLeaveRequest.value
                              //                     .toDate?.isNotEmpty ??
                              //                 false) &&
                              //             (leaveController.selectedLeaveRequest
                              //                     .value.fromDate?.isNotEmpty ??
                              //                 false)))) {
                              // GoRouter.of(context).pop(context);
                              showConfirmationDialog(
                                title: 'Cancel Leave Request',
                                actionButton: 'Confirm',
                                heading:
                                    'Are you sure you want to cancel this leave request?',
                                context,
                                onPressed: () {
                                  leaveController.cancelLeaveRequest(
                                    leaveCancelModel: LeaveCancelModel(
                                      requestId: leaveId,
                                    ),
                                  );
                                },
                              );
                              // GoRouter.of(context).pop(context);
                              // } else {
                              //   // GoRouter.of(context).pop(context);
                              //   showCancelLeaveDialog(context, leaveController,
                              //       leaveId, fromDate, toDate, customDates);
                              // }
                            }),
                      ),
                    );
                  }
                  return adjustHieght(0);
                }),
                adjustHieght(20.h),
              ],
            );
          }),
        ),
      ),
    );
  }

  void openDocument(String url, BuildContext context, List<String> urls) {
    String fileType =
        url.split('.').last.toLowerCase(); // Extract file extension
    if (fileType == 'pdf') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => Scaffold(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            primary: true,
            appBar: AppBar(
              surfaceTintColor: knill,
              title: Text(
                'PDF Viewer',
                style: Theme.of(context)
                    .textTheme
                    .displaySmall
                    ?.copyWith(fontSize: 19),
              ),
            ),
            body: SfPdfViewer.network(
              url,
              canShowPageLoadingIndicator: true,
              key: _pdfViewerKey,
            ),
          ),
        ),
      );
    } else if (['jpg', 'jpeg', 'png'].contains(fileType)) {
      urls = List.from(urls);
      urls.removeWhere((e) => e.split('.').last == 'pdf');
      int index = urls.indexWhere((e) => e == url);
      GoRouter.of(context).pushNamed(
        Routes.slidablePhotoGallery,
        extra: {
          'images': urls, // Passing only one image, modify as needed
          'memory': false,
          'initial': index == -1 ? 0 : index
        },
      );
    } else {
      // Handle unsupported file types if necessary
      print("Unsupported file type: $fileType");
    }
  }
}

final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

Widget buildInfoRow(
    IconData icon, String label, String value, BuildContext context,
    {int maxLines = 1, Color textcolor = kblack}) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 2.h),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                size: 14.w,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              label,
              maxLines: maxLines,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context)
                  .textTheme
                  .displaySmall
                  ?.copyWith(color: kGreyNormal),
            ),
          ],
        ),
        Text(
          " $value",
          maxLines: maxLines,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context)
              .textTheme
              .displaySmall
              ?.copyWith(color: textcolor),
        ),
      ],
    ),
  );
}

/// Shows a confirmation dialog before canceling a leave
void showCancelLeaveDialog(
    BuildContext context,
    LeaveController leaveController,
    String leaveId,
    String? fromDate,
    String? toDate,
    List<String>? customDates) {
  List<String> allDates = [];
  List<String> selectedDates = [];

  if ((fromDate?.isNotEmpty ?? false) && (toDate?.isNotEmpty ?? false)) {
    DateTime start = DateTime.parse(fromDate!);
    DateTime end = DateTime.parse(toDate!);
    allDates = List.generate(
      end.difference(start).inDays + 1,
      (index) => DateTimeFormater.formatDateOnly(
          start.add(Duration(days: index)).toString()),
    );
  } else if (customDates != null && customDates.isNotEmpty) {
    allDates = customDates
        .map((date) => DateTimeFormater.formatDateOnly(date))
        .toList();
  }

  showDialog(
    context: context,
    builder: (BuildContext dialogContext) {
      return Dialog(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Cancel Leave Request",
                style: Theme.of(context)
                    .textTheme
                    .displaySmall
                    ?.copyWith(fontSize: 16.sp),
              ),
              Flexible(
                child: CancelCustomDateSelectionWidget(
                    allDates: allDates, selectedDates: selectedDates),
              ),
              // adjustHieght(10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: EventButton(
                      onTap: () => GoRouter.of(dialogContext).pop(),
                      text: "Cancel",
                      outlineBorder: true,
                      textColr: kneon,
                      outlineBorderClr: kneon,
                    ),
                  ),
                  adjustWidth(10.w),
                  Expanded(
                    child: Obx(
                      () => EventButton(
                        onTap: () {
                          if (selectedDates.isNotEmpty) {
                            List<String> formattedDates = [];
                            if (selectedDates.length != allDates.length) {
                              formattedDates = selectedDates.map((date) {
                                return DateTimeFormater.formatYearMonthDate2(
                                    date);
                              }).toList();
                            }
                            leaveController.cancelLeaveRequest(
                              leaveCancelModel: LeaveCancelModel(
                                requestId: leaveId,
                                cancelledDates: formattedDates,
                              ),
                            );
                            GoRouter.of(dialogContext).pop();
                          } else {
                            showCustomToast(
                                message: "Please select at least one date.",
                                backgroundColor: kred);
                          }
                        },
                        textColr: kwhite,
                        showGradiant: false,
                        text: leaveController.isCancellingLeave.value
                            ? 'Loading...'
                            : "Confirm",
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

class CancelCustomDateSelectionWidget extends StatefulWidget {
  const CancelCustomDateSelectionWidget({
    super.key,
    required this.allDates,
    required this.selectedDates,
  });

  final List<String> allDates;
  final List<String> selectedDates;

  @override
  State<CancelCustomDateSelectionWidget> createState() =>
      _CancelCustomDateSelectionWidgetState();
}

class _CancelCustomDateSelectionWidgetState
    extends State<CancelCustomDateSelectionWidget> {
  bool selectAll = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text("Select the leave dates you want to cancel",
            style: Theme.of(context).textTheme.displaySmall),
        adjustHieght(5),
        Flexible(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: kBorderRadius10,
              border: Border.all(width: 0.3),
              color: kwhite,
            ),
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: widget.allDates.length,
              separatorBuilder: (context, index) => adjustHieght(0),
              itemBuilder: (context, index) {
                String date = widget.allDates[index];
                bool isSelected = widget.selectedDates.contains(date);
                // return Container(height: 50, width: 200, color: kred);
                return Card(
                  color: kneon.withOpacity(0.1),
                  elevation: 0,
                  child: CheckboxListTile(
                    activeColor: kneon,
                    checkColor: kwhite,
                    side: const BorderSide(color: kGreyNormal),
                    title: Text(date,
                        style: Theme.of(context).textTheme.displaySmall),
                    value: isSelected,
                    onChanged: (bool? value) {
                      setState(() {
                        if (value == true) {
                          widget.selectedDates.add(date);
                        } else {
                          widget.selectedDates.remove(date);
                        }
                      });
                    },
                  ),
                );
              },
            ),
          ),
        ),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          activeColor: kneon,
          checkColor: kwhite,
          side: const BorderSide(color: kGreyNormal),
          title: Text('   Select all',
              style: Theme.of(context).textTheme.displaySmall),
          value: widget.selectedDates.length == widget.allDates.length,
          onChanged: (bool? value) {
            setState(() {
              widget.selectedDates.clear();
              if (value == true) {
                widget.selectedDates.addAll(widget.allDates);
              }
            });
          },
        )
      ],
    );
  }
}
