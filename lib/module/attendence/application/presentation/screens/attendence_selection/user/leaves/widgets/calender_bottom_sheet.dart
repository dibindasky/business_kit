import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'leave_success_dialog.dart';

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
    return SizedBox(
      width: double.infinity,
      // height: khieght * 0.7,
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
                      GoRouter.of(context).pop(context);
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
            adjustHieght(15),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 20),
              child: Card(
                color: kGrayLight.withOpacity(0.2),
                elevation: 0,
                child: Container(
                  width: 310.w,
                  height: 65.h,
                  decoration: BoxDecoration(
                    borderRadius: kBorderRadius5,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 10),
                    child: Text(
                      'Please note that you can only select an overtime duration of up to 3 consecutive days.',
                      style:
                          Theme.of(context).textTheme.displaySmall?.copyWith(),
                    ),
                  ),
                ),
              ),
            ),
            adjustHieght(20),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 20),
              child: Column(
                children: [
                  Stack(
                    children: [
                      CalendarDatePicker(
                        initialCalendarMode: DatePickerMode.day,
                        initialDate: initialDate,
                        firstDate:
                            DateTime.now().subtract(Duration(days: year * 365)),
                        lastDate: last != 0
                            ? DateTime.now().add(
                                Duration(days: 365 * last),
                              )
                            : year == 0
                                ? DateTime.now().add(
                                    const Duration(days: 365 * 100),
                                  )
                                : DateTime.now(),
                        onDateChanged: (date) {
                          int year = date.year;
                          String month = date.month.toString().length == 1
                              ? '0${date.month}'
                              : date.month.toString();
                          String day = date.day.toString().length == 1
                              ? '0${date.day}'
                              : date.day.toString();
                          onPressed('$year-$month-$day');
                        },
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 15, right: 20),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Start',
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(fontSize: 15.sp),
                            ),
                            Text(
                              'End',
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(fontSize: 15.sp),
                            ),
                          ],
                        ),
                        adjustHieght(5.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '15 Dec 2023',
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                            Text(
                              'Choose Date',
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  adjustHieght(20),
                  Padding(
                    padding: const EdgeInsets.only(left: 15, right: 20),
                    child: EventButton(
                      text: 'Apply Leave',
                      textColr: kwhite,
                      onTap: () {
                        Navigator.of(context).pop();
                        showLeaveSuccessDialog(context: context);
                      },
                      width: 320.w,
                      color: neonNewLinearGradient,
                    ),
                  ),
                  adjustHieght(20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
