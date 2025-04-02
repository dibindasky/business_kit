import 'dart:developer';

import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/holiday/holiday_controller.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_request_model/leave_request_model.dart';
import 'package:bizkit/utils/animations/custom_expansion_view_more_less_buttons.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/marquee/overflow_marquee_text.dart';
import 'package:bizkit/utils/text_field/textform_field.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:bizkit/utils/show_dialogue/dailog.dart';
import 'package:iconsax/iconsax.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../../utils/constants/constant.dart';
import 'calender_bottom_sheet.dart';

class AttendenceAddNewLeaveScreen extends StatefulWidget {
  const AttendenceAddNewLeaveScreen({super.key});

  @override
  State<AttendenceAddNewLeaveScreen> createState() =>
      _AttendenceAddNewLeaveScreenState();
}

class _AttendenceAddNewLeaveScreenState
    extends State<AttendenceAddNewLeaveScreen> {
  String? leaveType;
  final TextEditingController selectDateTextEditingController =
      TextEditingController();

  static int getDateDifference(String date1, String date2) {
    final parsedDate1 = DateTime.tryParse(date1);
    final parsedDate2 = DateTime.tryParse(date2);

    if (parsedDate1 == null || parsedDate2 == null) return 0;

    return parsedDate2.difference(parsedDate1).inDays;
  }

  @override
  Widget build(BuildContext context) {
    final HolidayController holidaysController = Get.find<HolidayController>();
    final LeaveController leaveController = Get.find<LeaveController>();
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 8),
              child: SingleChildScrollView(
                child: Form(
                  key: leaveController.leaveRequestFormKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              leaveController.selectedFiles.clear();
                              leaveController.selectedRange.value =
                                  PickerDateRange(
                                      DateTime.now(), DateTime.now());
                              leaveController.leaveReasonController.clear();
                              leaveController.fromDate.value = '';
                              leaveController.toDate.value = '';
                              leaveController.selectedDates.clear();
                              leaveController.isDateRangeEnabled.value = false;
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
                          adjustWidth(15.w),
                          Text(
                            'Apply Leave',
                            style: Theme.of(context).textTheme.displayMedium,
                          )
                        ],
                      ),
                      adjustHieght(15.h),
                      Card(
                        elevation: 0,
                        child: Obx(() => Container(
                              // width: 320.w,
                              height: 45.h,
                              decoration: BoxDecoration(
                                borderRadius: kBorderRadius10,
                                border: Border.all(
                                  color: leaveController.leaveTypeError.value
                                      ? kred
                                      : Colors.transparent,
                                ),
                              ),
                              //             child: PopupMenuButton<Category>(
                              // onSelected: (value) {
                              //   controller.changeCategory(value);
                              // },
                              // itemBuilder: (context) => controller.categories
                              //     .map((item) => PopupMenuItem<Category>(
                              //           value: item,
                              //           child: Text(
                              //             item.name ?? '',
                              //             overflow: TextOverflow.ellipsis,
                              //             style: Theme.of(context)
                              //                 .textTheme
                              //                 .displaySmall
                              //                 ?.copyWith(fontSize: 13.sp),
                              //           ),
                              //         ))
                              //     .toList(),
                              // child: Container(
                              //   decoration: BoxDecoration(
                              //     border: Border.all(color: Colors.grey.shade300),
                              //     borderRadius: BorderRadius.circular(4),
                              //   ),
                              //   padding:
                              //       const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              //   child: Row(
                              //     mainAxisSize: MainAxisSize.min,
                              //     children: [
                              //       Expanded(
                              //         child: Text(
                              //           controller.selectedCategoryId.value.name ?? '',
                              //           overflow: TextOverflow.ellipsis,
                              //           style: Theme.of(context)
                              //               .textTheme
                              //               .displaySmall
                              //               ?.copyWith(
                              //                   fontSize: 13.sp,
                              //                   fontWeight: FontWeight.w400),
                              //         ),
                              //       ),
                              //       const SizedBox(width: 4),
                              //       const Icon(Icons.keyboard_arrow_down_rounded, size: 16),
                              //     ],
                              //   ),
                              // ));
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      isExpanded: true,
                                      icon: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15),
                                        child: leaveController
                                                .isFetchingLeaveStatus.value
                                            ? const SizedBox(
                                                height: 20,
                                                width: 20,
                                                child:
                                                    CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                ),
                                              )
                                            : Icon(
                                                Icons
                                                    .keyboard_arrow_down_rounded,
                                                color: leaveController
                                                        .leaveTypeError.value
                                                    ? kred
                                                    : Theme.of(context)
                                                        .colorScheme
                                                        .onSecondary,
                                              ),
                                      ),
                                      hint: Text(leaveType ?? 'Leave Type',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall),
                                      items: leaveController.leaveTypes
                                          .map<DropdownMenuItem<String>>(
                                              (dynamic value) {
                                        String stringValue = value as String;
                                        return DropdownMenuItem<String>(
                                          value: stringValue,
                                          child: Obx(() => Text(
                                                "$stringValue (${(leaveController.leaveStatus[stringValue]?.balance ?? 0)} left)",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall,
                                              )),
                                        );
                                      }).toList(),
                                      onChanged: (String? value) {
                                        if (leaveController
                                            .isSubmittingLeaveRequest
                                            .value) return;
                                        setState(() {
                                          leaveType = value;
                                          leaveController.leaveTypeError.value =
                                              false;
                                        });
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            )),
                      ),
                      Obx(() => AnimatedOpacity(
                            duration: const Duration(milliseconds: 300),
                            opacity: leaveController.leaveTypeError.value
                                ? 1.0
                                : 0.0,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10, top: 5),
                              child: Text(
                                "Leave type is required",
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(color: kred, fontSize: 11.sp),
                              ),
                            ),
                          )),
                      adjustHieght(5.h),
                      Container(
                        height: 130.h,
                        decoration: BoxDecoration(
                          borderRadius: kBorderRadius5,
                        ),
                        child: CustomTextFormField(
                          enabled:
                              !leaveController.isSubmittingLeaveRequest.value,
                          fillColor: kwhite,
                          labelText: 'Reason',
                          maxLines: 11,
                          autoValidateMode: AutovalidateMode.onUserInteraction,
                          textCapitalization: TextCapitalization.sentences,
                          maxlegth: 300,
                          // validator: (value) {
                          //   if (value!.trim().isEmpty) {
                          //     return 'Reason is required';
                          //   }
                          //   return null;
                          // },
                          controller: leaveController.leaveReasonController,
                          // style: Theme.of(context).textTheme.displaySmall,
                          onTapOutside: () => FocusScope.of(context).unfocus(),
                          // decoration: InputDecoration(
                          //     focusedErrorBorder: OutlineInputBorder(
                          //         borderSide: const BorderSide(
                          //           color: kred,
                          //           width: 1,
                          //         ),
                          //         borderRadius: kBorderRadius10),
                          //     errorBorder: OutlineInputBorder(
                          //         borderSide: const BorderSide(
                          //           color: kred,
                          //           width: 1,
                          //         ),
                          //         borderRadius: kBorderRadius10),
                          //     errorStyle: Theme.of(context)
                          //         .textTheme
                          //         .displaySmall
                          //         ?.copyWith(color: kred, fontSize: 11.sp),
                          //     fillColor: kwhite,
                          //     border: InputBorder.none,
                          //     focusedBorder: InputBorder.none,
                          //     enabledBorder: OutlineInputBorder(
                          //         borderSide: const BorderSide(
                          //           color: knill,
                          //           width: 1,
                          //         ),
                          //         borderRadius: kBorderRadius10),
                          //     hintText: 'Reason',
                          //     hintStyle:
                          //         Theme.of(context).textTheme.displaySmall),
                        ),
                      ),
                      adjustHieght(10.h),
                      Obx(() {
                        if (leaveController.selectedFiles.isEmpty) {
                          return GestureDetector(
                            onTap: leaveController.pickFiles,
                            child: Card(
                              elevation: 0,
                              child: Container(
                                height: 45.h,
                                decoration: BoxDecoration(
                                  borderRadius: kBorderRadius5,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 17),
                                      child: Text(
                                        'Attachments if any',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                      ),
                                    ),
                                    Container(
                                      decoration: const BoxDecoration(
                                        color: kblack,
                                        borderRadius: BorderRadius.only(
                                          topRight: Radius.circular(10),
                                          bottomRight: Radius.circular(10),
                                        ),
                                      ),
                                      width: 105.w,
                                      height: 55.h,
                                      child: Center(
                                        child: Text(
                                          'Browse',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        } else {
                          return adjustWidth(0);
                        }
                      }),
                      adjustHieght(10.h),
                      Padding(
                        padding: const EdgeInsets.only(right: 50, left: 10),
                        child: OverflowMarqueeText(
                          text:
                              'Allowed file type : JPG, Png, Jpeg, pdf only File under 1 Mb can be uploaded',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(color: kGreyNormal, fontSize: 10),
                        ),
                      ),
                      Obx(() {
                        if (leaveController.selectedFiles.isNotEmpty) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              adjustHieght(10.h),
                              Text('Selected Files:',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(
                                        color: kGreyNormal,
                                      )),
                              adjustHieght(10.h),
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(children: [
                                  GestureDetector(
                                    onTap: leaveController.pickFiles,
                                    child: SizedBox(
                                      width: 109.w,
                                      height: 60.h,
                                      child: Card(
                                        elevation: 0,
                                        margin: EdgeInsets.only(right: 10.w),
                                        child: Padding(
                                          padding: const EdgeInsets.all(12.0),
                                          child: Column(
                                            children: [
                                              Icon(
                                                Iconsax.add,
                                                color: kneon,
                                                size: 30.w,
                                              ),
                                              Text(
                                                'Add File',
                                                maxLines: 1,
                                                softWrap: true,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall
                                                    ?.copyWith(fontSize: 9),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  ...leaveController.selectedFiles
                                      .map(
                                        (file) => Stack(
                                          children: [
                                            FadeIn(
                                              animate: true,
                                              child: SizedBox(
                                                width: 109.w,
                                                height: 60.h,
                                                child: FadeInRight(
                                                  animate: true,
                                                  child: Card(
                                                    elevation: 0,
                                                    margin: EdgeInsets.only(
                                                        right: 10.w),
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              12.0),
                                                      child: Column(
                                                        children: [
                                                          Icon(
                                                            Iconsax
                                                                .document_copy5,
                                                            color: kneon,
                                                            size: 30.w,
                                                          ),
                                                          Text(
                                                            file.name,
                                                            maxLines: 1,
                                                            softWrap: true,
                                                            style: Theme.of(
                                                                    context)
                                                                .textTheme
                                                                .displaySmall
                                                                ?.copyWith(
                                                                    fontSize:
                                                                        9),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              right: 15,
                                              top: 5,
                                              child: GestureDetector(
                                                onTap: () {
                                                  showConfirmationDialog(
                                                    context,
                                                    heading:
                                                        'Are you sure you want to remove',
                                                    title:
                                                        'Remove Confirmation',
                                                    actionButton: 'Remove',
                                                    onPressed: () {
                                                      leaveController
                                                          .selectedFiles
                                                          .remove(file);
                                                    },
                                                  );
                                                },
                                                child: FadeInRight(
                                                  animate: true,
                                                  child: const CircleAvatar(
                                                    backgroundColor: kblack,
                                                    radius: 10,
                                                    child: Icon(
                                                      Icons.close,
                                                      color: kwhite,
                                                      size: 12,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                      .toList(),
                                ]),
                              ),
                            ],
                          );
                        } else {
                          return kempty;
                        }
                      }),
                      adjustHieght(10.h),
                      GestureDetector(
                        onTap: () {
                          if (leaveController.isSubmittingLeaveRequest.value) {
                            return;
                          }
                          if (holidaysController
                              .isFetchingHolidaysError.value) {
                            holidaysController.getHolidays();
                          }
                          leaveController.selectedDatesCalendar.clear();
                          leaveController.fromDateCalendar.value = '';
                          leaveController.toDateCalendar.value = '';
                          showModalBottomSheet(
                            context: context,
                            enableDrag: true,
                            isDismissible: true,
                            showDragHandle: true,
                            constraints:
                                BoxConstraints(maxHeight: khieght * 0.9),
                            isScrollControlled: true,
                            backgroundColor:
                                Theme.of(context).scaffoldBackgroundColor,
                            builder: (BuildContext context) {
                              return CalendarBottomSheet(
                                datePicker: selectDateTextEditingController,
                                onPressed: (_) {},
                              );
                            },
                          );
                        },
                        child: Card(
                          elevation: 0,
                          child: Obx(() => Container(
                                height: 45.h,
                                decoration: BoxDecoration(
                                    borderRadius: kBorderRadius10,
                                    border: Border.all(
                                        color:
                                            leaveController.leaveDateError.value
                                                ? kred
                                                : knill)),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 17),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Obx(() {
                                        return Text(
                                          leaveController.fromDate.value
                                                      .isNotEmpty ||
                                                  leaveController
                                                      .toDate.value.isNotEmpty
                                              ? '${leaveController.fromDate.value}  to  ${leaveController.toDate.value}'
                                              : 'Select Date',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall,
                                        );
                                      }),
                                      holidaysController
                                              .isFetchingHolidays.value
                                          ? const SizedBox(
                                              height: 20,
                                              width: 20,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                              ))
                                          : Icon(
                                              Iconsax.calendar_25,
                                              color: leaveController
                                                      .leaveDateError.value
                                                  ? kred
                                                  : kblack,
                                            ),
                                    ],
                                  ),
                                ),
                              )),
                        ),
                      ),
                      Obx(() => AnimatedOpacity(
                            duration: const Duration(milliseconds: 300),
                            opacity: leaveController.leaveDateError.value
                                ? 1.0
                                : 0.0,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10, top: 5),
                              child: Text(
                                "Leave date is required",
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(color: kred, fontSize: 11.sp),
                              ),
                            ),
                          )),
                      Obx(() {
                        final bool range =
                            leaveController.fromDate.value.isNotEmpty ||
                                leaveController.toDate.value.isNotEmpty;
                        int count = range
                            ? (getDateDifference(leaveController.fromDate.value,
                                leaveController.toDate.value))
                            : leaveController.selectedDates.length;
                        if (leaveType != null &&
                            (count >
                                (leaveController.leaveStatus[leaveType ?? '']
                                        ?.balance ??
                                    0))) {
                          return Text(
                              '* You are applying for dates more than your available balance, there is a chance of your leave request may get rejected or it will get marked as LOP',
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(color: kred.withOpacity(0.5)));
                        }
                        return adjustHieght(0);
                      }),
                      Obx(() {
                        if (leaveController.fromDate.isNotEmpty &&
                            leaveController.toDate.isNotEmpty &&
                            leaveController
                                .alredyAppliedDatesError.isNotEmpty) {
                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              adjustHieght(10),
                              Text(
                                  'Leave request for ${leaveController.alredyAppliedDatesError.toString().replaceFirst(']', '').replaceFirst('[', '')} dates',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(color: kred.withOpacity(0.5))),
                            ],
                          );
                        }
                        return adjustHieght(0);
                      }),
                      Obx(() => leaveController.selectedDates.isNotEmpty
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Selected Dates:',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(
                                          color: kGreyNormal,
                                        )),
                                ExpandableViewMoreViewLessContainer(
                                  child: Wrap(
                                    spacing: 5.0,
                                    runSpacing: 0.0,
                                    children: leaveController.selectedDates
                                        .map((date) {
                                      return Obx(() {
                                        final chipColor = (leaveController
                                                    .alredyAppliedDatesError
                                                    .contains(DateTimeFormater
                                                        .dateTimeFormat(date))
                                                ? kred
                                                : kneon)
                                            .withOpacity(0.2);
                                        return Chip(
                                          label: Text(
                                              DateTimeFormater.dateTimeFormat(
                                                  date),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall
                                                  ?.copyWith(fontSize: 11.sp)),
                                          side: BorderSide.none,
                                          deleteIconColor: kblack,
                                          onDeleted: () {
                                            if (leaveController
                                                .isSubmittingLeaveRequest
                                                .value) return;
                                            leaveController.selectedDates
                                                .remove(date);
                                          },
                                          backgroundColor: chipColor,
                                          elevation: 2,
                                        );
                                      });
                                    }).toList(),
                                  ),
                                ),
                              ],
                            )
                          : kempty),
                      adjustHieght(60.h),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 10,
              left: 20.w,
              right: 20.w,
              child: Obx(
                () {
                  if (leaveController.isSubmittingLeaveRequest.value) {
                    return const LoadingAnimation();
                  } else {
                    return FadeInUp(
                      animate: true,
                      child: EventButton(
                        borderRadius: 5,
                        text: 'Apply Leave',
                        textColr: kwhite,
                        onTap: () {
                          bool error = false;
                          // Validate leave type
                          if (leaveType == null || leaveType!.isEmpty) {
                            leaveController.leaveTypeError.value = true;
                            error = true;
                          } else {
                            leaveController.leaveTypeError.value =
                                false; // Reset error if valid
                          }

                          // Validate date selection
                          if (leaveController.isDateRangeEnabled.value) {
                            // If date range mode is enabled, ensure both start and end dates are selected
                            if (leaveController.fromDate.isEmpty ||
                                leaveController.toDate.isEmpty) {
                              leaveController.leaveDateError.value = true;
                              error = true;
                            } else {
                              leaveController.leaveDateError.value = false;
                            }
                          } else {
                            // If multiple selection mode, ensure at least one date is selected
                            if (leaveController.selectedDates.isEmpty) {
                              leaveController.leaveDateError.value = true;
                              error = true;
                            } else {
                              leaveController.leaveDateError.value = false;
                            }
                          }

                          if (error) {
                            return;
                          }

                          if (leaveController.leaveRequestFormKey.currentState!
                                  .validate() &&
                              !leaveController.leaveDateError.value &&
                              !leaveController.leaveTypeError.value) {
                            leaveController.submitLeaveRequest(
                              context: context,
                              leaveRequestModel: LeaveRequestModel(
                                documents: [],
                                leaveCategory: leaveType ?? '',
                                reason:
                                    leaveController.leaveReasonController.text,
                              ),
                            );
                          }
                        },
                        textStyle: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(fontSize: 13.sp),
                        showGradiant: false,
                      ),
                    );
                  }
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
