import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/holiday/holiday_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import '../../../../../../controller/leave/leave_controller.dart';

class CalendarBottomSheet extends StatefulWidget {
  const CalendarBottomSheet({
    super.key,
    required this.datePicker,
    required this.onPressed,
    this.initialDate,
    this.year = 0,
    this.last = 0,
  });

  final TextEditingController datePicker;
  final void Function(String) onPressed;
  final int year;
  final int last;
  final DateTime? initialDate;

  @override
  State<CalendarBottomSheet> createState() => _CalendarBottomSheetState();
}

class _CalendarBottomSheetState extends State<CalendarBottomSheet> {
  // List<

  @override
  Widget build(BuildContext context) {
    final LeaveController leaveController = Get.find<LeaveController>();
    final HolidayController holidaysController = Get.find<HolidayController>();
    return Obx(
      () => Stack(
        children: [
          SizedBox(
            width: double.infinity,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.only(top: 20, left: 20, right: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Choose Your Dates',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(fontSize: 15.sp),
                        ),
                        GestureDetector(
                          onTap: () {
                            GoRouter.of(context).pop();
                            FocusScope.of(context).unfocus();
                          },
                          child: CircleAvatar(
                            backgroundColor:
                                Theme.of(context).colorScheme.onPrimary,
                            child: Icon(
                              Icons.close,
                              size: 18.sp,
                              color: Theme.of(context).colorScheme.onTertiary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 15.h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Card(
                      color: kGrayLight.withOpacity(0.2),
                      elevation: 0,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'To select multiple consecutive dates, enable "Date Range Selection".',
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                            adjustHieght(8.h),
                            Text(
                              'If you only need specific days, keep it disabled and select dates individually.',
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(letterSpacing: 1.0),
                            ),
                            adjustHieght(15.h),
                            Flash(
                              animate: true,
                              child: Text(
                                'Tip: Changing this option will reset your selected dates.',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall!
                                    .copyWith(
                                      fontStyle: FontStyle.italic,
                                      color: kGreyNormal,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Card(
                      color: kGrayLight.withOpacity(0.2),
                      elevation: 0,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Enable Date Range Selection",
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                            Obx(() => Switch(
                                  value:
                                      leaveController.isDateRangeEnabled.value,
                                  onChanged: (value) {
                                    leaveController.isDateRangeEnabled.value =
                                        value;
                                    leaveController.selectedDatesCalendar
                                        .clear();
                                    leaveController.fromDateCalendar.value = '';
                                    leaveController.toDateCalendar.value = '';
                                  },
                                )),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  holidaysController.isFetchingHolidays.value
                      ? Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          child: Column(
                            children: [
                              Image.asset(calendarImg),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Fetching holidays.Please wait a moment....',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall,
                                  ),
                                  adjustWidth(5.w),
                                  const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        )
                      : holidaysController.isFetchingHolidaysError.value
                          ? Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 30),
                              child: Column(
                                children: [
                                  Image.asset(calendarImg),
                                  Text(
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 3,
                                    'Unable to load holidays. Tap the button to try again.',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall,
                                  ),
                                  adjustHieght(5.h),
                                  EventButton(
                                    width: 150.w,
                                    text: 'Try again',
                                    textColr: kwhite,
                                    color: const LinearGradient(
                                        colors: [kblack, kblack]),
                                    onTap: () {
                                      holidaysController.getHolidays();
                                    },
                                  ),
                                  adjustHieght(5.h),
                                ],
                              ),
                            )
                          : FadeInUp(
                              animate: true,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: SizedBox(
                                  width: double.infinity,
                                  height: 300.h,
                                  child: Obx(() {
                                    final date = DateTime.now();
                                    return SfDateRangePicker(
                                      selectionTextStyle:
                                          Theme.of(context).textTheme.bodySmall,
                                      selectionShape:
                                          DateRangePickerSelectionShape.circle,
                                      maxDate: DateTime(date.year, 12, 31),
                                      minDate: DateTime(date.year, 01, 01),
                                      monthViewSettings:
                                          DateRangePickerMonthViewSettings(
                                        enableSwipeSelection: false,
                                        specialDates: holidaysController
                                            .holidays
                                            .map((holiday) => DateTime.parse(
                                                holiday.date ?? ''))
                                            .toList(),
                                        blackoutDates: holidaysController
                                            .holidays
                                            .map((holiday) => DateTime.parse(
                                                holiday.date ?? ''))
                                            .toList(),
                                      ),
                                      monthCellStyle:
                                          DateRangePickerMonthCellStyle(
                                        specialDatesTextStyle: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(color: kred),
                                        blackoutDateTextStyle: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(color: kred),
                                        // specialDatesDecoration: BoxDecoration(
                                        //   // color: kred.withOpacity(0.1),
                                        //   border: Border.all(
                                        //       color: kred.withOpacity(0.5)),
                                        //   shape: BoxShape.circle,
                                        // ),
                                      ),
                                      headerStyle: DateRangePickerHeaderStyle(
                                        backgroundColor: Theme.of(context)
                                            .scaffoldBackgroundColor,
                                      ),
                                      backgroundColor: Theme.of(context)
                                          .scaffoldBackgroundColor,
                                      showActionButtons: false,
                                      enablePastDates: false,
                                      selectionMode: leaveController
                                              .isDateRangeEnabled.value
                                          ? DateRangePickerSelectionMode.range
                                          : DateRangePickerSelectionMode
                                              .multiple,
                                      allowViewNavigation: true,
                                      initialSelectedDates:
                                          leaveController.selectedDatesCalendar,
                                      initialSelectedRange:
                                          leaveController.selectedRange.value,
                                      onSelectionChanged:
                                          (DateRangePickerSelectionChangedArgs
                                              args) {
                                        if (args.value is DateTime) {
                                          leaveController.changeFromDate(
                                              DateTimeFormater.dateTimeFormat(
                                                  args.value));
                                          leaveController.changeToDate("");
                                          leaveController.leaveDateError.value =
                                              false;
                                        } else if (args.value
                                            is PickerDateRange) {
                                          PickerDateRange range = args.value;
                                          leaveController.changeFromDate(
                                              DateTimeFormater.dateTimeFormat(
                                                  args.value.startDate ??
                                                      DateTime.now()));
                                          leaveController.changeToDate(
                                              DateTimeFormater.dateTimeFormat(
                                                  args.value.endDate ??
                                                      args.value.startDate ??
                                                      DateTime.now()));
                                          leaveController.leaveDateError.value =
                                              false;
                                          leaveController.selectedRange.value =
                                              range;
                                        } else if (args.value
                                            is List<DateTime>) {
                                          leaveController.leaveDateError.value =
                                              false;
                                          // Multiple dates selection
                                          leaveController.selectedDatesCalendar
                                              .value = args.value;
                                        }
                                      },
                                      initialDisplayDate: DateTime.now(),
                                    );
                                  }),
                                ),
                              ),
                            ),
                  Padding(
                    padding: const EdgeInsets.only(left: 15, right: 20),
                    child: Column(
                      children: [
                        Obx(() => Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                FadeIn(
                                  animate: true,
                                  child: Text(
                                      leaveController.isDateRangeEnabled.value
                                          ? leaveController
                                                  .fromDate.value.isNotEmpty
                                              ? 'Start'
                                              : ''
                                          : leaveController
                                                  .selectedDates.isNotEmpty
                                              ? 'Selected Dates'
                                              : '',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall
                                          ?.copyWith(
                                              fontSize: leaveController
                                                      .isDateRangeEnabled.value
                                                  ? 15.sp
                                                  : 13.sp)),
                                ),
                                if (leaveController.isDateRangeEnabled.value)
                                  Text(
                                      leaveController
                                              .toDateCalendar.value.isNotEmpty
                                          ? 'End'
                                          : '',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall
                                          ?.copyWith(fontSize: 15.sp)),
                              ],
                            )),
                        SizedBox(height: 5.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Obx(() => leaveController.isDateRangeEnabled.value
                                ? Text(
                                    leaveController.fromDateCalendar.value,
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall,
                                  )
                                : Expanded(
                                    child: Wrap(
                                      spacing: 6.0,
                                      runSpacing: 0.0,
                                      children: leaveController
                                          .selectedDatesCalendar
                                          .map((date) {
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
                                          backgroundColor:
                                              kneon.withOpacity(0.2),
                                          elevation: 2,
                                        );
                                      }).toList(),
                                    ),
                                  )),
                            Obx(() => leaveController.isDateRangeEnabled.value
                                ? Text(leaveController.toDateCalendar.value,
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall)
                                : kempty),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (leaveController.selectedDatesCalendar.isNotEmpty ||
                      leaveController.fromDateCalendar.value.isNotEmpty ||
                      leaveController.toDateCalendar.value.isNotEmpty)
                    adjustHieght(60.h)
                  else
                    adjustHieght(0.h)
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 10.h,
            left: 20.w,
            right: 20.w,
            child: Padding(
              padding: const EdgeInsets.only(left: 15, right: 20),
              child: Obx(() {
                if (leaveController.selectedDatesCalendar.isNotEmpty ||
                    leaveController.fromDateCalendar.value.isNotEmpty ||
                    leaveController.toDateCalendar.value.isNotEmpty) {
                  return FadeInUp(
                    animate: true,
                    child: EventButton(
                      text: 'Confirm',
                      textColr: kwhite,
                      onTap: () {
                        FocusScope.of(context).unfocus();
                        GoRouter.of(context).pop();
                        if (leaveController.fromDateCalendar.value.isNotEmpty) {
                          leaveController.fromDate.value =
                              leaveController.fromDateCalendar.value;
                        }
                        if (leaveController.toDateCalendar.value.isNotEmpty) {
                          leaveController.toDate.value =
                              leaveController.toDateCalendar.value;
                        }
                        if (leaveController.selectedDatesCalendar.isNotEmpty) {
                          leaveController.selectedDatesCalendar.sort((a, b) =>
                              a.compareTo(b));
                          leaveController.selectedDates.value =
                              leaveController.selectedDatesCalendar;
                        }
                      },
                      width: 320.w,
                      borderRadius: 10,
                      showGradiant: false,
                    ),
                  );
                } else {
                  return kempty;
                }
              }),
            ),
          ),
        ],
      ),
    );
  }
}
