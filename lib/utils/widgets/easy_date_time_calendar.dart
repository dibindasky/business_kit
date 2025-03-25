import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DateSelectionAttendanceTimeSheet extends StatelessWidget {
  const DateSelectionAttendanceTimeSheet({
    super.key,
    required this.loading,
    required this.onPressed,
    required this.firstDate,
    required this.focusDate,
    required this.lastDate,
  });

  final bool loading;
  final Function(DateTime date) onPressed;
  final DateTime firstDate;
  final DateTime focusDate;
  final DateTime lastDate;

  @override
  Widget build(BuildContext context) {
    return loading
        ? SizedBox(
            height: 80,
            child: ShimmerLoader(
              itemCount: 5,
              height: 80,
              width: 70,
              seprator: adjustWidth(5),
              scrollDirection: Axis.horizontal,
            ),
          )
        : EasyInfiniteDateTimeLine(
            timeLineProps: const EasyTimeLineProps(
              vPadding: 20,
              hPadding: 0,
            ),
            firstDate: firstDate,
            lastDate: lastDate,
            focusDate: focusDate,
            showTimelineHeader: false,
            itemBuilder: (context, date, isSelected, onTap) {
              return GestureDetector(
                  onTap: () {
                    onTap();
                    onPressed(date);
                  },
                  child: Stack(
                    children: [
                      Card(
                        elevation: isSelected ? 3 : 1,
                        margin: const EdgeInsets.all(1),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          decoration: BoxDecoration(
                            borderRadius: kBorderRadius5,
                            color: isSelected
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context).colorScheme.onTertiary,
                          ),
                          padding: const EdgeInsets.all(5),
                          margin: EdgeInsets.symmetric(
                              vertical: isSelected ? 0 : 5.h,
                              horizontal: isSelected ? 0 : 3.w),
                          height: 70.h,
                          width: isSelected ? 90.w : 70.w,
                          child: Center(
                            child: FittedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  if (isSelected)
                                    Text(
                                      (isSelected && date.day != 1)
                                          ? "${DateTimeFormater.getMonth(date.month)}, ${date.year}"
                                          : (date.day == 1)
                                              ? ' ${date.year}'
                                              : DateTimeFormater.getWeekDay(
                                                  date.weekday),
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall
                                          ?.copyWith(
                                            color: isSelected ? kwhite : kblack,
                                          ),
                                    ),
                                  if (!isSelected)
                                    Row(
                                      children: [
                                        Text(
                                          DateTimeFormater.getWeekDay(
                                              date.weekday),
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(
                                                color: isSelected
                                                    ? kwhite
                                                    : kblack,
                                              ),
                                        ),
                                      ],
                                    ),
                                  if (!isSelected) adjustHieght(4),
                                  Row(
                                    children: [
                                      Text(
                                        date.day.toString(),
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium
                                            ?.copyWith(
                                              fontSize: 17.sp,
                                              color:
                                                  isSelected ? kwhite : kblack,
                                            ),
                                      ),
                                    ],
                                  ),
                                  if (isSelected)
                                    Row(
                                      children: [
                                        Text(
                                          DateTimeFormater.getWeekDay(
                                              date.weekday),
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(
                                                color: isSelected
                                                    ? kwhite
                                                    : kblack,
                                              ),
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (date.day == 1)
                        Align(
                          alignment: Alignment.centerLeft,
                          child: RotatedBox(
                            quarterTurns: -1,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(8),
                                    topRight: Radius.circular(8)),
                                color: isSelected ? kwhite : kneon,
                              ),
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                vertical: 2,
                                horizontal: 2,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    (date.day == 1 && date.month == 1)
                                        ? date.year.toString()
                                        : DateTimeFormater.getMonthFull(
                                            date.month),
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(
                                            color: isSelected ? kneon : kwhite),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                    ],
                  ));
            },
            activeColor: kneon,
            selectionMode: const SelectionMode.autoCenter(),
            onDateChange: (date) {
              // attendanceController.handleDateSelection(date);
            },
          );
  }
}
