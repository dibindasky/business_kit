import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leave_request_model/leave_request_model.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/marquee/overflow_marquee_text.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:bizkit/utils/show_dialogue/dailog.dart';
import 'package:iconsax/iconsax.dart';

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

  @override
  Widget build(BuildContext context) {
    final LeaveController leaveController = Get.find<LeaveController>();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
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
                          leaveController.leaveReasonController.clear();
                          leaveController.fromDate.value = '';
                          leaveController.toDate.value = '';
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
                        'Leave Apply',
                        style: Theme.of(context).textTheme.displayMedium,
                      )
                    ],
                  ),
                  adjustHieght(15.h),
                  Card(
                    elevation: 0,
                    child: Obx(() => Container(
                          width: 320.w,
                          height: 45.h,
                          decoration: BoxDecoration(
                            borderRadius: kBorderRadius5,
                            border: Border.all(
                              color: leaveController.leaveTypeError.value
                                  ? kred
                                  : Colors.transparent,
                            ),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              isExpanded: true,
                              icon: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 15),
                                child: Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  color: leaveController.leaveTypeError.value
                                      ? kred
                                      : Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                ),
                              ),
                              hint: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 17),
                                child: Text(leaveType ?? 'Leave Type',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall),
                              ),
                              items: leaveController.leaveTypes
                                  .map<DropdownMenuItem<String>>(
                                      (dynamic value) {
                                String stringValue = value as String;
                                return DropdownMenuItem<String>(
                                  value: stringValue,
                                  child: Text(
                                    stringValue,
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall,
                                  ),
                                );
                              }).toList(),
                              onChanged: (String? value) {
                                setState(() {
                                  leaveType = value;
                                  leaveController.leaveTypeError.value = false;
                                });
                              },
                            ),
                          ),
                        )),
                  ),
                  Obx(() => AnimatedOpacity(
                        duration: const Duration(milliseconds: 300),
                        opacity:
                            leaveController.leaveTypeError.value ? 1.0 : 0.0,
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
                  Card(
                    elevation: 0,
                    child: Container(
                      width: 320.w,
                      height: 130.h,
                      decoration: BoxDecoration(
                        borderRadius: kBorderRadius5,
                      ),
                      child: TextFormField(
                        maxLines: 7,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        textCapitalization: TextCapitalization.sentences,
                        validator: (value) {
                          if (value!.trim().isEmpty) {
                            return 'Reason is required';
                          }

                          return null;
                        },
                        controller: leaveController.leaveReasonController,
                        style: Theme.of(context).textTheme.displaySmall,
                        onTapOutside: (event) =>
                            FocusScope.of(context).unfocus(),
                        decoration: InputDecoration(
                            errorBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: kred,
                                  width: 1,
                                ),
                                borderRadius: kBorderRadius10),
                            errorStyle: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(color: kred, fontSize: 11.sp),
                            fillColor: knill,
                            border: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            hintText: 'Reason',
                            hintStyle:
                                Theme.of(context).textTheme.displaySmall),
                      ),
                    ),
                  ),
                  adjustHieght(10.h),
                  GestureDetector(
                    onTap: leaveController.pickFiles,
                    child: Card(
                      elevation: 0,
                      child: Container(
                        width: 320.w,
                        height: 45.h,
                        decoration: BoxDecoration(
                          borderRadius: kBorderRadius5,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 17),
                              child: Text(
                                'Attachments if any',
                                style: Theme.of(context).textTheme.displaySmall,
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
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  adjustHieght(10.h),
                  Padding(
                    padding: const EdgeInsets.only(right: 50, left: 10),
                    child: OverflowMarqueeText(
                      text:
                          'Allowed file type : JPG only File under 1 Mb can be uploaded',
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(color: kGreyNormal, fontSize: 10),
                    ),
                  ),
                  adjustHieght(10.h),
                  Obx(() {
                    if (leaveController.selectedFiles.isNotEmpty) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          adjustHieght(10.h),
                          Text('Selected Files:',
                              style: Theme.of(context).textTheme.displaySmall),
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
                                                  padding: const EdgeInsets.all(
                                                      12.0),
                                                  child: Column(
                                                    children: [
                                                      Icon(
                                                        Iconsax.document_copy5,
                                                        color: kneon,
                                                        size: 30.w,
                                                      ),
                                                      Text(
                                                        file.name,
                                                        maxLines: 1,
                                                        softWrap: true,
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .displaySmall
                                                            ?.copyWith(
                                                                fontSize: 9),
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
                                                title: 'Remove Confirmation',
                                                actionButton: 'Remove',
                                                onPressed: () {
                                                  leaveController.selectedFiles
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
                      showModalBottomSheet(
                        context: context,
                        constraints: BoxConstraints(maxHeight: khieght * 0.9),
                        isScrollControlled: true,
                        backgroundColor:
                            Theme.of(context).scaffoldBackgroundColor,
                        builder: (BuildContext context) {
                          return CalendarBottomSheet(
                            datePicker: selectDateTextEditingController,
                            onPressed: (p0) {},
                          );
                        },
                      );
                    },
                    child: Card(
                      elevation: 0,
                      child: Obx(() => Container(
                            width: 320.w,
                            height: 45.h,
                            decoration: BoxDecoration(
                                borderRadius: kBorderRadius5,
                                border: Border.all(
                                    color: leaveController.leaveDateError.value
                                        ? kred
                                        : knill)),
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 17),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Obx(() => Text(
                                        leaveController.fromDate.value
                                                    .isNotEmpty ||
                                                leaveController
                                                    .toDate.value.isNotEmpty
                                            ? leaveController
                                                    .isDateRangeEnabled.value
                                                ? '${leaveController.fromDate.value}  to  ${leaveController.toDate.value}'
                                                : leaveController.fromDate.value
                                            : 'Select Date',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                      )),
                                  Icon(
                                    Iconsax.calendar_25,
                                    color: leaveController.leaveDateError.value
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
                        opacity:
                            leaveController.leaveDateError.value ? 1.0 : 0.0,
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
                  adjustHieght(40.h),
                  Obx(
                    () {
                      if (leaveController.isSubmittingLeaveRequest.value) {
                        return const LoadingAnimation();
                      } else {
                        return EventButton(
                          borderRadius: 5,
                          text: 'Apply Leave',
                          textColr: kwhite,
                          onTap: () {
                            // Validate leave type
                            if (leaveType == null || leaveType!.isEmpty) {
                              leaveController.leaveTypeError.value = true;
                            } else {
                              leaveController.leaveTypeError.value =
                                  false; // Reset error if valid
                            } // Validate date selection

                            if (leaveController.fromDate.value.isEmpty) {
                              leaveController.leaveDateError.value = true;
                            } else {
                              leaveController.leaveDateError.value =
                                  false; // Reset error if valid
                            }

                            if (!leaveController.leaveTypeError.value &&
                                leaveController
                                    .leaveRequestFormKey.currentState!
                                    .validate() &&
                                !leaveController.leaveDateError.value) {
                              leaveController.submitLeaveRequest(
                                context: context,
                                leaveRequestModel: LeaveRequestModel(
                                  attachements: [],
                                  leaveCategory: leaveType ?? '',
                                  reason: leaveController
                                      .leaveReasonController.text,
                                ),
                              );
                            }
                          },
                          width: 320.w,
                          textStyle: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(fontSize: 13.sp),
                          color: neonNewLinearGradient,
                        );
                      }
                    },
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
