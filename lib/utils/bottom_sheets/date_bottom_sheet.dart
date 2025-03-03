import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class DatePickingBottomSheet extends StatelessWidget {
  const DatePickingBottomSheet({
    super.key,
    required this.datePicker,
    required this.onPressed,
    this.initialDate,
    this.firstDate,
    this.year = 0,
    this.last = 0,
  });

  final TextEditingController datePicker;
  final void Function(String) onPressed;
  final int year;
  final int last;
  final DateTime? initialDate;
  final DateTime? firstDate;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: khieght * 0.6,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Choose the date',
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(fontSize: 13),
                  ),
                  const Icon(
                    Icons.calendar_month_outlined,
                    color: kneon,
                  ),
                ],
              ),
            ),
            adjustHieght(20),
            Column(
              children: [
                CalendarDatePicker(
                  initialDate: initialDate,
                  firstDate: firstDate ??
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    EventButton(
                        width: 90.w,
                        hieght: 40.h,
                        outlineBorder: true,
                        text: 'Cancel',
                        outlineBorderClr: kneon,
                        textColr: kneon,
                        onTap: () {
                          GoRouter.of(context).pop(context);
                        }),
                    adjustWidth(10),
                    EventButton(
                        width: 90.w,
                        hieght: 40.h,
                        showGradiant: false,
                        text: 'Ok',
                        textColr: kwhite,
                        onTap: () {
                          GoRouter.of(context).pop(context);
                        }),
                    adjustWidth(20)
                  ],
                ),
                kHeight50,
              ],
            ),
          ],
        ),
      ),
    );
  }
}
