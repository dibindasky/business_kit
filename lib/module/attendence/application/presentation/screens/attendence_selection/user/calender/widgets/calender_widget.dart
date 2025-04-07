import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/holiday/holiday_controller.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class CalendarWidget extends StatefulWidget {
  const CalendarWidget(
      {super.key, this.leaves = true, this.todayHighlightColor});
  final bool leaves;
  final Color? todayHighlightColor;

  @override
  _CalendarWidgetState createState() => _CalendarWidgetState();
}

class _CalendarWidgetState extends State<CalendarWidget> {
  final DateRangePickerController _controller = DateRangePickerController();
  int count = 0;

  @override
  Widget build(BuildContext context) {
    final holidayController = Get.find<HolidayController>();
    final leavesController = Get.find<LeaveController>();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0),
      child: Obx(
        () => RefreshIndicator(
          onRefresh: () async {
            await holidayController.getHolidays();
            if (widget.leaves) {
              leavesController.setLeaveRangesForCalender(
                  fromDateView: leavesController.fromDateView,
                  endDateView: leavesController.endDateView);
            }
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              (holidayController.isFetchingHolidays.value &&
                      leavesController.isFetchingLeaveRequests.value)
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Column(
                        children: [
                          Image.asset(calendarImg),
                          Text(
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            'Fetching holidays & leaves . Please wait a moment....',
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                          const LoadingAnimation(),
                        ],
                      ),
                    )
                  : FadeInDown(
                      animate: true,
                      from: 20,
                      child: SizedBox(
                        width: double.infinity,
                        height: 300.h,
                        child: Obx(() {
                          final date = DateTime.now();
                          bool toDayLeave = false;
                          bool toDayHoliday = false;

                          // Extract blackout dates from leaves
                          List<DateTime> blackoutDates = [];
                          if (widget.leaves) {
                            for (var leave in leavesController.leavesrequests) {
                              try {
                                // show only approved leaves in calendar
                                if (leave.status == "approved") {
                                  // Add fromDate and toDate if available
                                  if (leave.fromDate != null &&
                                      leave.toDate != null) {
                                    DateTime fromDate =
                                        DateTime.parse(leave.fromDate!);
                                    DateTime toDate =
                                        DateTime.parse(leave.toDate!);

                                    // Add all dates from fromDate to toDate
                                    for (DateTime d = fromDate;
                                        d.isBefore(toDate
                                            .add(const Duration(days: 1)));
                                        d = d.add(const Duration(days: 1))) {
                                      if (date.year == d.year &&
                                          date.month == d.month &&
                                          date.day == d.day) {
                                        toDayLeave = true;
                                      } else {
                                        blackoutDates.add(d);
                                      }
                                    }
                                  } else if (leave.fromDate != null) {
                                    final fromDate =
                                        DateTime.parse(leave.fromDate!);

                                    if (date.year == fromDate.year &&
                                        date.month == fromDate.month &&
                                        date.day == fromDate.day) {
                                      toDayLeave = true;
                                    } else {
                                      blackoutDates.add(fromDate);
                                    }
                                  }

                                  // Add custom dates if available
                                  if (leave.customDates != null &&
                                      leave.customDates!.isNotEmpty) {
                                    for (String dateStr in leave.customDates!) {
                                      final customDay = DateTime.parse(dateStr);

                                      if (date.year == customDay.year &&
                                          date.month == customDay.month &&
                                          date.day == customDay.day) {
                                        toDayLeave = true;
                                      } else {
                                        blackoutDates.add(customDay);
                                      }
                                    }
                                  }
                                }
                              } catch (e) {
                                debugPrint("Error parsing leave date: $e");
                              }
                            }
                          }

                          // Extract special dates (holidays)
                          List<DateTime> specialDates = [];
                          for (var holiday in holidayController.holidays) {
                            try {
                              if (holiday.date != null &&
                                  holiday.date!.isNotEmpty) {
                                final holiDayDate =
                                    DateTime.parse(holiday.date!);
                                if (date.year == holiDayDate.year &&
                                    date.month == holiDayDate.month &&
                                    date.day == holiDayDate.day) {
                                  toDayHoliday = true;
                                } else {
                                  specialDates.add(holiDayDate);
                                }
                              }
                            } catch (e) {
                              debugPrint("Error parsing holiday date: $e");
                            }
                          }
                          final todayTextStyle = Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(
                                  color: kneon, fontWeight: FontWeight.w900);
                          final specialDatesTextStyle = Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(color: kOrange);
                          final specialDatesDecoration = BoxDecoration(
                            color: kOrange.withOpacity(0.05),
                            border: Border.all(
                                color: kOrange.withOpacity(0.5), width: 1),
                            shape: BoxShape.circle,
                          );
                          final blackoutDateTextStyle = Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(color: kred);
                          final blackoutDatesDecoration = BoxDecoration(
                            color: kred.withOpacity(0.05),
                            border: Border.all(
                                color: kred.withOpacity(0.5), width: 1),
                            shape: BoxShape.circle,
                          );
                          return SfDateRangePicker(
                            onViewChanged: (data) {
                              /// to avoid unnecessary call in the initial building
                              if (count++ == 0) {
                                return;
                              }
                              holidayController.getHolidayInDateRange(
                                  start: data.visibleDateRange.startDate,
                                  end: data.visibleDateRange.endDate);
                              if (widget.leaves) {
                                leavesController.setLeaveRangesForCalender(
                                    fromDateView:
                                        data.visibleDateRange.startDate,
                                    endDateView: data.visibleDateRange.endDate);
                              }
                            },
                            controller: _controller,
                            toggleDaySelection: false,
                            view: DateRangePickerView.month,
                            onSelectionChanged:
                                (DateRangePickerSelectionChangedArgs args) {
                              _controller.selectedDate = null;
                            },
                            selectionTextStyle:
                                Theme.of(context).textTheme.bodySmall,
                            selectionShape:
                                DateRangePickerSelectionShape.circle,
                            maxDate: DateTime(date.year, 12, 31),
                            minDate: DateTime(date.year, 1, 1),
                            monthViewSettings: DateRangePickerMonthViewSettings(
                              enableSwipeSelection: false,
                              viewHeaderStyle: DateRangePickerViewHeaderStyle(
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(fontSize: 14.sp),
                              ),
                              specialDates: blackoutDates,
                              blackoutDates: specialDates,
                            ),
                            monthCellStyle: DateRangePickerMonthCellStyle(
                              todayCellDecoration: BoxDecoration(
                                color: (toDayHoliday
                                    ? kred.withOpacity(0.1)
                                    : toDayLeave
                                        ? kOrange.withOpacity(0.1)
                                        : knill),
                                border: Border.all(color: kneon, width: 1),
                                shape: BoxShape.circle,
                              ),
                              todayTextStyle: toDayHoliday
                                  ? blackoutDateTextStyle
                                  : toDayLeave
                                      ? specialDatesTextStyle
                                      : todayTextStyle,
                              textStyle:
                                  Theme.of(context).textTheme.displaySmall,
                              specialDatesTextStyle: specialDatesTextStyle,
                              specialDatesDecoration: specialDatesDecoration,
                              blackoutDateTextStyle: blackoutDateTextStyle,
                              blackoutDatesDecoration: blackoutDatesDecoration,
                            ),
                            showTodayButton: false,
                            headerStyle: DateRangePickerHeaderStyle(
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(fontSize: 15.sp),
                              backgroundColor:
                                  Theme.of(context).scaffoldBackgroundColor,
                            ),
                            backgroundColor:
                                Theme.of(context).scaffoldBackgroundColor,
                            showActionButtons: false,
                            navigationMode: DateRangePickerNavigationMode.snap,
                            showNavigationArrow: false,
                            enablePastDates: true,
                            allowViewNavigation: true,
                            todayHighlightColor: knill,
                            initialDisplayDate: DateTime.now(),
                          );
                        }),
                      ),
                    ),
              // Add legend to explain colors
              if (!holidayController.isFetchingHolidays.value)
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Obx(() {
                        return _buildLegendItem(context, kred, "Holidays",
                            loading:
                                holidayController.isFetchingHolidays.value);
                      }),
                      SizedBox(width: 20.w),
                      if (widget.leaves)
                        Obx(() {
                          return _buildLegendItem(context, kOrange, "Leaves",
                              loading: leavesController
                                  .isFetchingLeaveRequests.value);
                        }),
                      const Spacer(),
                      Obx(() {
                        if (holidayController.isFetchingHolidays.value ||
                            (widget.leaves &&
                                leavesController
                                    .isFetchingLeaveRequests.value)) {
                          return const LoadingAnimation(width: 0.1);
                        }
                        return kempty;
                      })
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLegendItem(BuildContext context, Color color, String label,
      {bool loading = false}) {
    return Flash(
      animate: true,
      child: Row(
        children: [
          Container(
            width: 16.w,
            height: 16.w,
            decoration: BoxDecoration(
              border: Border.all(
                color: color.withOpacity(0.7),
              ),
              shape: BoxShape.circle,
            ),
            child: Padding(
              padding: const EdgeInsets.all(2.0),
              child: CircleAvatar(
                backgroundColor: color.withOpacity(0.7),
              ),
            ),
          ),
          SizedBox(width: 4.w),
          Text(
            loading ? "Loading..." : label,
            style: Theme.of(context).textTheme.displaySmall,
          ),
        ],
      ),
    );
  }
}
