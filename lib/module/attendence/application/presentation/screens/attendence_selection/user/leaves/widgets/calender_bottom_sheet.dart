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

class CalendarBottomSheet extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final LeaveController leaveController = Get.find<LeaveController>();

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 20, left: 20, right: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Set the dates',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  GestureDetector(
                    onTap: () {
                      GoRouter.of(context).pop();
                      FocusScope.of(context).unfocus();
                    },
                    child: CircleAvatar(
                      backgroundColor: Theme.of(context).colorScheme.onPrimary,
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
              padding: const EdgeInsets.only(left: 15, right: 20),
              child: Card(
                color: kGrayLight.withOpacity(0.2),
                elevation: 0,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  child: Text(
                    'Please note that you can only select an overtime duration of up to 3 consecutive days.',
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    "Date Range",
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  Obx(() => Switch(
                        value: leaveController.isDateRangeEnabled.value,
                        onChanged: (value) {
                          leaveController.isDateRangeEnabled.value = value;
                        },
                      )),
                ],
              ),
            ),
            SizedBox(height: 20.h),
            SizedBox(
              width: double.infinity,
              height: 300.h,
              child: Obx(() {
                return SfDateRangePicker(
                  headerStyle: DateRangePickerHeaderStyle(
                    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                  ),
                  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                  showActionButtons: false,
                  enablePastDates: false,
                  selectionMode: leaveController.isDateRangeEnabled.value
                      ? DateRangePickerSelectionMode.range
                      : DateRangePickerSelectionMode.single,
                  onSelectionChanged:
                      (DateRangePickerSelectionChangedArgs args) {
                    if (args.value is DateTime) {
                      leaveController.changeFromDate(
                          DateTimeFormater.dateTimeFormat(args.value));
                      leaveController.changeToDate("");
                      leaveController.leaveDateError.value = false;
                    } else if (args.value is PickerDateRange) {
                      PickerDateRange range = args.value;
                      leaveController.changeFromDate(
                          DateTimeFormater.dateTimeFormat(
                              args.value.startDate ?? DateTime.now()));
                      leaveController.changeToDate(
                          DateTimeFormater.dateTimeFormat(args.value.endDate ??
                              args.value.startDate ??
                              DateTime.now()));
                      leaveController.leaveDateError.value = false;
                      leaveController.selectedRange.value = range;
                    }
                  },
                  initialDisplayDate: DateTime.now(),
                );
              }),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 20),
              child: Column(
                children: [
                  Obx(() => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                              leaveController.isDateRangeEnabled.value
                                  ? 'Start'
                                  : 'Date',
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(fontSize: 15.sp)),
                          if (leaveController.isDateRangeEnabled.value)
                            Text('End',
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
                      Obx(() => Text(leaveController.fromDate.value,
                          style: Theme.of(context).textTheme.displaySmall)),
                      Obx(() => leaveController.isDateRangeEnabled.value
                          ? Text(leaveController.toDate.value,
                              style: Theme.of(context).textTheme.displaySmall)
                          : kempty),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 20),
              child: EventButton(
                text: 'Done',
                textColr: kwhite,
                onTap: () {
                  GoRouter.of(context).pop();
                },
                width: 320.w,
                color: neonNewLinearGradient,
              ),
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
