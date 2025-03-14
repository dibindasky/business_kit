import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/attendence/attendence_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/timesheet/widgets/late_login_card.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/timesheet/widgets/time_sheet_list_activity.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/activity_container_widget.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/home_dialogs/break_in_confirmation_dialog.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendance_record.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendence_responce.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/break.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/request.dart';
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
              attendanceTimeSheetAppBar(context),
              AttendanceTimeSheetSortDropDown(
                  attendanceController: attendanceController),
              // calender & list view
              const DateSelectionAttendanceTimeSheet(),
              // leaves
              Obx(() {
                final date = DateTimeFormater.dateTimeFormat(
                    attendanceController.selectedDate.value);
                final selectedModel = attendanceController.attendenceList[date];
                final leaveList = attendanceController.leaveList[date];
                return Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        ActivityListDayWiseTimeSheet(attendance: selectedModel),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: leaveList?.length ?? 0,
                          itemBuilder: (context, index) {
                            final data = leaveList![index];
                            return FadeInRight(
                              animate: true,
                              child: LeaveTimeSheetCard(
                                request: data,
                              ),
                            );
                          },
                        ),
                        // adjustHieght(1.h),
                        // FadeInRight(
                        //   animate: true,
                        //   child: const LateLoginCard(
                        //     duration: 20,
                        //     reason: 'Traffic',
                        //     approvedBy: 'Joshua',
                        //   ),
                        // ),
                        // adjustHieght(1.h),
                        // FadeInRight(
                        //   animate: true,
                        //   child: const LateLoginCard(
                        //     duration: 20,
                        //     reason: 'Traffic',
                        //     approvedBy: 'Joshua',
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget attendanceTimeSheetAppBar(BuildContext context) {
    return Row(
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
    );
  }
}

class AttendanceTimeSheetSortDropDown extends StatelessWidget {
  const AttendanceTimeSheetSortDropDown({
    super.key,
    required this.attendanceController,
  });

  final AttendenceController attendanceController;

  @override
  Widget build(BuildContext context) {
    return Row(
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
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Text(
                        attendanceController.selectedTimeSheetSortOption.value,
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                    ),
                    items: attendanceController.timeSheetSortOptions
                        .map<DropdownMenuItem<String>>((String value) {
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
    this.attendance,
  });

  final Rx<AttendenceResponce>? attendance;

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
        Padding(
          padding: const EdgeInsets.only(top: 5, bottom: 10),
          child: Obx(
            () {
              if ((controller.attendenceList[DateTimeFormater.dateTimeFormat(
                          controller.selectedDate.value)] ==
                      null) &&
                  controller.timeSheetLoading.value) {
                return ShimmerLoader(
                  itemCount: 3,
                  height: 80,
                  width: double.infinity,
                  seprator: adjustHieght(5),
                );
              }

              // Get attendance records
              final attendanceRecords = controller
                      .attendenceList[DateTimeFormater.dateTimeFormat(
                          controller.selectedDate.value)]
                      ?.value
                      .attendance
                      ?.attendaceRecord ??
                  [];

              return Column(
                children: [
                  AttendanceTimeSheetListActivity(
                      attendanceRecords: attendanceRecords),
                  if (attendance?.value.attendance?.lateLoginRequestId != null)
                    LateOrEarlyLogs(
                        title: 'Late Login',
                        subTitle: attendance
                                    ?.value.attendance?.lateLoginAcceptedBy !=
                                null
                            ? ("accepted by:\n${attendance?.value.attendance?.lateLoginAcceptedBy?.name ?? ''}")
                            : attendance?.value.attendance
                                        ?.lateLoginRejectedBy !=
                                    null
                                ? ("rejected by:\n${attendance?.value.attendance?.lateLoginRejectedBy?.name ?? ''}")
                                : 'Requested',
                        status:
                            attendance?.value.attendance?.lateLoginAcceptedBy !=
                                    null
                                ? true
                                : attendance?.value.attendance
                                            ?.lateLoginRejectedBy !=
                                        null
                                    ? false
                                    : null),
                  if (attendance?.value.attendance?.earlyLogoutRequestId !=
                      null)
                    LateOrEarlyLogs(
                        title: 'Early Logout',
                        subTitle: attendance
                                    ?.value.attendance?.earlyLogoutAcceptedBy !=
                                null
                            ? ("accepted by:\n${attendance?.value.attendance?.earlyLogoutAcceptedBy?.name ?? ''}")
                            : attendance?.value.attendance
                                        ?.earlyLogoutRejectedBy !=
                                    null
                                ? ("rejected by:\n${attendance?.value.attendance?.earlyLogoutRejectedBy?.name ?? ''}")
                                : 'Requested',
                        status: attendance
                                    ?.value.attendance?.earlyLogoutAcceptedBy !=
                                null
                            ? true
                            : attendance?.value.attendance
                                        ?.earlyLogoutRejectedBy !=
                                    null
                                ? false
                                : null),
                ],
              );
            },
          ),
        ),
        adjustHieght(5.h),
      ],
    );
  }
}

class LateOrEarlyLogs extends StatelessWidget {
  const LateOrEarlyLogs(
      {super.key, required this.title, required this.subTitle, this.status});
  final String title;
  final String subTitle;
  final bool? status;

  @override
  Widget build(BuildContext context) {
    final color = status == null
        ? kyellow
        : status!
            ? kgreen
            : kred;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
      decoration: BoxDecoration(color: kwhite, borderRadius: kBorderRadius15),
      child: ListTile(
        leading: CircleAvatar(
            backgroundColor: kneon.withOpacity(0.1),
            child: Icon(
              status == null
                  ? Icons.warning
                  : status!
                      ? Icons.login
                      : Icons.logout,
              color: color,
            )),
        title: Text(
          title,
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                fontSize: 12.sp,
              ),
        ),
        subtitle: Text(
          subTitle,
          style: Theme.of(context)
              .textTheme
              .displaySmall
              ?.copyWith(color: kGreyNormal, fontSize: 11.sp),
        ),
        trailing: Text(
          status == null
              ? 'PENDING'
              : status!
                  ? 'ACCEPTED'
                  : 'REJECTED',
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                color: color,
                fontSize: 11.sp,
              ),
        ),
      ),
    );
  }
}
