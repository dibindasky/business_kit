import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/attendence/attendence_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/timesheet/widgets/late_login_card.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/activity_container_widget.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/home_dialogs/break_in_confirmation_dialog.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendence_responce.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/break.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class AttendenceTimeSheetScreen extends StatefulWidget {
  const AttendenceTimeSheetScreen({super.key});

  @override
  State<AttendenceTimeSheetScreen> createState() =>
      _AttendenceTimeSheetScreenState();
}

class _AttendenceTimeSheetScreenState extends State<AttendenceTimeSheetScreen> {
  @override
  Widget build(BuildContext context) {
    final attendanceController = Get.find<AttendenceController>();
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        attendanceController.changeSortSelectionTimeSheet('Last Week');
      },
    );
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      GoRouter.of(context).pop(context);
                    },
                    child: CircleAvatar(
                      backgroundColor: Theme.of(context).colorScheme.onPrimary,
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        size: 18.sp,
                        color: Theme.of(context).colorScheme.onTertiary,
                      ),
                    ),
                  ),
                  adjustWidth(20.w),
                  Text(
                    'Timesheet',
                    style: Theme.of(context).textTheme.displayMedium,
                  )
                ],
              ),
              Row(
                children: [
                  Obx(
                    () => Card(
                      elevation: 0,
                      child: Container(
                        width: 140.w,
                        height: 30.h,
                        decoration: BoxDecoration(
                          borderRadius: kBorderRadius5,
                        ),
                        child: DropdownButtonHideUnderline(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: DropdownButton<String>(
                              isExpanded: true,
                              borderRadius: kBorderRadius5,
                              hint: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 6),
                                child: Text(
                                  attendanceController
                                      .selectedTimeSheetSortOption.value,
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                              ),
                              items: attendanceController.timeSheetSortOptions
                                  .map<DropdownMenuItem<String>>(
                                      (String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: EventButton(
                                    text: value,
                                    borderRadius: 5,
                                    textColr: kwhite,
                                    hieght: 35.h,
                                    onTap: () {
                                      GoRouter.of(context).pop();
                                      attendanceController
                                          .changeSortSelectionTimeSheet(value);
                                    },
                                    width: double.infinity,
                                    color: const LinearGradient(
                                      colors: [
                                        kblack,
                                        kblack,
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (String? value) {
                                // attendanceController.changeSortSelectionTimeSheet(value);
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
              // calender list view
              const DateSelectionAttendanceTimeSheet(),

              Expanded(
                child: Obx(() {
                  final selectedModel = attendanceController.attendenceList[
                      DateTimeFormater.dateTimeFormat(
                          attendanceController.selectedDate.value)];
                  if (selectedModel == null &&
                      attendanceController.timeSheetLoading.value) {
                    return ShimmerLoader(
                      itemCount: 5,
                      height: 80,
                      width: double.infinity,
                      seprator: adjustHieght(5),
                    );
                  } else if (selectedModel == null) {
                    return Center(
                      child: Text('Nothing to show',
                          style: Theme.of(context).textTheme.displaySmall),
                    );
                  }
                  return SizedBox(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          ActivityListDayWiseTimeSheet(
                              attendance: selectedModel),
                          FadeInRight(
                            animate: true,
                            child: const LateLoginCard(
                              duration: 20,
                              reason: 'Traffic',
                              approvedBy: 'Joshua',
                            ),
                          ),
                          adjustHieght(1.h),
                          FadeInRight(
                            animate: true,
                            child: const LateLoginCard(
                              duration: 20,
                              reason: 'Traffic',
                              approvedBy: 'Joshua',
                            ),
                          ),
                          adjustHieght(1.h),
                          FadeInRight(
                            animate: true,
                            child: const LateLoginCard(
                              duration: 20,
                              reason: 'Traffic',
                              approvedBy: 'Joshua',
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DateSelectionAttendanceTimeSheet extends StatelessWidget {
  const DateSelectionAttendanceTimeSheet({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final attendanceController = Get.find<AttendenceController>();
    return Obx(() => attendanceController.timeSheetCalenderLoader.value
        ? ShimmerLoader(
            itemCount: 5,
            height: 80,
            width: 50,
            seprator: adjustWidth(5),
            scrollDirection: Axis.horizontal,
          )
        : EasyInfiniteDateTimeLine(
            timeLineProps: const EasyTimeLineProps(
              vPadding: 20,
              hPadding: 0,
            ),
            firstDate: attendanceController.firstDate.value,
            lastDate: attendanceController.lastDate.value,
            focusDate: attendanceController.selectedDate.value,
            showTimelineHeader: false,
            itemBuilder: (context, date, isSelected, onTap) {
              return GestureDetector(
                  onTap: () {
                    onTap();
                    attendanceController.handleDateSelection(date);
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
                                  // Row(
                                  //   children: [
                                  //     Text(
                                  //       DateTimeFormater.getMonth(date.month),
                                  //       style: Theme.of(context)
                                  //           .textTheme
                                  //           .displaySmall
                                  //           ?.copyWith(
                                  //             color: isSelected
                                  //                 ? kwhite
                                  //                 : kblack,
                                  //           ),
                                  //     ),
                                  //   ],
                                  // ),
                                  Row(
                                    children: [
                                      Text(
                                        DateTimeFormater.getWeekDay(
                                            date.weekday),
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(
                                              color:
                                                  isSelected ? kwhite : kblack,
                                            ),
                                      ),
                                    ],
                                  ),
                                  adjustHieght(3),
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
          ));
  }
}

class ActivityListDayWiseTimeSheet extends StatelessWidget {
  const ActivityListDayWiseTimeSheet({
    super.key,
    required this.attendance,
  });

  final Rx<AttendenceResponce> attendance;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AttendenceController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your Activity',
                style: Theme.of(context)
                    .textTheme
                    .displaySmall
                    ?.copyWith(fontSize: 14.sp),
              ),
            ],
          ),
        ),
        adjustHieght(5.h),
        Obx(
          () {
            final breaksLength =
                attendance.value.attendance?.breaks?.length ?? 0;
            final listLength = 0;
            //  breaksLength +
            //     ((attendance.value.attendance?.loginTime?.isNotEmpty ?? false)
            //         ? 1
            //         : 0) +
            //     ((attendance.value.attendance?.logoutTime?.isNotEmpty ?? false)
            //         ? 1
            //         : 0);
            final clockOut =false;
            //  attendance.value.attendance?.logoutTime != null;
            if (listLength == 0) {
              return Align(
                  alignment: Alignment.topCenter,
                  child: Text('No activites to show',
                      style: Theme.of(context).textTheme.displaySmall));
            }
            return SizedBox(
              width: double.infinity,
              child: ListView.separated(
                reverse: true,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                separatorBuilder: (context, index) => kHeight5,
                itemCount: listLength + 1,
                itemBuilder: (context, index) {
                  if (index >= listLength) return adjustHieght(0);
                  Break? breakModel;
                  bool clockouts = clockOut && (index == (listLength - 1));
                  return Obx(() {
                    if (!(clockouts || index == 0)) {
                      breakModel =
                          attendance.value.attendance?.breaks?[index - 1];
                    }
                    return FadeInUp(
                      child: AttendenceActivityContainerWidget(
                        color: lightColr,
                        icon: index == 0
                            ? Icons.login
                            : clockouts
                                ? Icons.logout
                                : Icons.coffee,
                        title: index == 0
                            ? 'Clock-In'
                            : clockouts
                                ? 'Clock-Out'
                                : 'Break',
                        subTitle: index == 0 || clockouts
                            ? (attendance.value.attendance?.date ?? 'Date')
                            : breakModel?.label ?? 'break',
                        trailingStatus: index == 0
                            ? 'On time'
                            : clockouts
                                ? 'On time'
                                : breakModel?.breakInTime ?? '',
                        trailingTime:
                        //  index == 0
                        //     ? attendance.value.attendance?.loginTime ?? ''
                        //     : clockouts
                        //         ? attendance.value.attendance?.logoutTime ?? ''
                        //         : breakModel?.breakOutTime ?? 
                                'time',
                        // breaks: breakModel,
                        // send brekInTap only while a break is active
                        // breakInTap: index == 0 ||
                        //         clockouts ||
                        //         (breakModel?.breakInTime != null) ||
                        //         clockOut
                        //     ? null
                        //     : () {
                        //         showBreakInDialog(
                        //             context: context, id: breakModel?.id);
                        //       },
                        // // break loading
                        // breakLoading: (index == 0 || clockouts)
                        //     ? false
                        //     : (breakModel?.breakOutTime == null &&
                        //         controller.beakOutLoading.value &&
                        //         breakModel?.id ==
                        //             controller.breakInLoadingId.value),
                      ),
                    );
                  });
                },
              ),
            );
          },
        ),
        adjustHieght(5.h),
      ],
    );
  }
}
