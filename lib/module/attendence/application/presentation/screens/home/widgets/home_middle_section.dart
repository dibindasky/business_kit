import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/controller/attendence/attendence_controller.dart';
import 'package:bizkit/module/attendence/application/controller/holiday/holiday_controller.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/clocks_widget.dart';
// import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/home_dialogs/break_in_confirmation_dialog.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/home_dialogs/late_login_eraly_logout_req_dialog.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/three_cards.dart';
import 'package:bizkit/utils/constants/constant.dart';
// import 'package:bizkit/utils/snackbar/flutter_toast.dart';
// import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';

import '../../../../../../../utils/constants/colors.dart';
import '../../../../controller/home/home_controller.dart';
// import 'home_dialogs/break_dialog.dart';
import 'home_dialogs/clockin_or_location_dialog.dart';
import 'home_dialogs/cockout_location_dialoge.dart';

class AttendenceHomeMiddleSection extends StatelessWidget {
  const AttendenceHomeMiddleSection({super.key});

  @override
  Widget build(BuildContext context) {
    final peltAndPellController = Get.find<PeltAndPellController>();
    final attendaceHomeController = Get.find<AttendenceHomeConroller>();
    final attendanceController = Get.find<AttendenceController>();

    return Obx(
      () {
        return Column(
          children: [
            adjustHieght(14.h),

            /// mini notifications
            // Center(
            //   child: Obx(
            //     () => FadeIn(
            //       animate: true,
            //       child: Text(
            //         attendaceHomeController.notifications[
            //             attendaceHomeController.currentNotificationIndex.value],
            //         key: ValueKey<int>(
            //             attendaceHomeController.currentNotificationIndex.value),
            //         style: Theme.of(context).textTheme.displaySmall?.copyWith(
            //               fontSize: 13.sp,
            //               color: Theme.of(context).colorScheme.primary,
            //             ),
            //       ),
            //     ),
            //   ),
            // ),
            adjustHieght(16.h),
            // time updation real time
            const RealTimeTimeDateUpdation(),
            adjustHieght(19.h),
            // break, clock, request
            SizedBox(
              height: 130.h,
              child: Stack(
                alignment: Alignment.center,
                // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // break
                  Obx(() {
                    // final breaks = attendanceController.isUserOnBreak();
                    return AttendanceMiddleThreeTile(
                      onTap: () {
                        GoRouter.of(context).pushNamed(Routes.attendenceLeaves);
                        Get.find<LeaveController>().getLeaveStatus();
                        Get.find<HolidayController>().getHolidays();
                        // if (attendanceController.isUserClockIn() &&
                        //     !attendanceController.isUserClockOut()) {
                        //   final breaks = attendanceController.isUserOnBreak();
                        //   attendanceController.beakOutLoading.value = false;
                        //   if (breaks == null) {
                        //     showBreakDialog(context: context);
                        //   } else {
                        //     showBreakInDialog(context: context);
                        //   }
                        // } else {
                        //   showCustomToast(
                        //       message: attendanceController.isUserClockOut()
                        //           ? 'Day Finished'
                        //           : 'Clock-In fist',
                        //       backgroundColor: kneonDark);
                        // }
                      },
                      label: 'Leaves',
                      // label: attendanceController.isUserOnBreak() != null
                      //     ? 'Break In'
                      //     : 'Break',
                      icon: sandClockLottieAnimation,
                      repeat: false,
                      // repeat: breaks != null,
                      alignment: attendaceHomeController.alignments[0],
                    );
                  }),
                  // clock in, clock out
                  Obx(
                    () => AttendanceMiddleThreeTile(
                      onTap: () {
                        if (attendanceController.attendenceLoading.value) {
                          return;
                        }
                        if (attendanceController.isUserClockOut()) {
                          // clock in
                          showClockInOrTrunOnLocationDialog(context: context);
                        } else if (!attendanceController.isUserClockOut()) {
                          // clock out
                          showClockOutOrTrunOnLocationDialog(context: context);
                        }
                      },
                      label: attendanceController.isUserClockIn()
                          ? 'Clock Out'
                          : 'Clock In',
                      icon: attendenceClockBtn,
                      image: true,
                      // icon: 'asset/module/attendance/clock_in.json',
                      repeat: true,
                      alignment: attendaceHomeController.alignments[1],
                    ),
                  ),
                  // early leave or login
                  Obx(
                    () => AttendanceMiddleThreeTile(
                      onTap: () {
                        attendanceController.clearEarlyLateLogFields();
                        lateLoginEarlyLogoutDialog(context: context);
                      },
                      icon: exitLottieAnimation,
                      repeat: false,
                      alignment: attendaceHomeController.alignments[2],
                      label: 'Request',
                    ),
                  ),
                ],
              ),
            ),
            // location fetch
            Obx(() => attendanceController.locationFetchingLoading.value
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Bounce(
                          from: 10,
                          infinite: true,
                          child: const Icon(Iconsax.location)),
                      adjustWidth(10),
                      Text(
                          attendanceController.locationFetchingLoading.value
                              ? 'Fetching ...'
                              : 'Loading ...',
                          style: Theme.of(context).textTheme.displaySmall),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      adjustWidth(10),
                      // const Icon(
                      //   Icons.location_on_rounded,
                      //   // size: 20,
                      // ),
                      adjustWidth(15),
                      attendanceController.currentLocation.value.isEmpty
                          ? Flexible(
                              child: GestureDetector(
                                onTap: () {
                                  attendanceController.fetchCurrentLocation();
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.location_on_rounded,
                                      size: 20,
                                    ),
                                    adjustWidth(5.w),
                                    Text('Turn on location',
                                        textAlign: TextAlign.center,
                                        maxLines: 5,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall),
                                  ],
                                ),
                              ),
                            )
                          : Flexible(
                              child: Text(
                                  attendanceController.currentLocation.value,
                                  textAlign: TextAlign.center,
                                  maxLines: 5,
                                  style:
                                      Theme.of(context).textTheme.displaySmall),
                            ),
                      adjustWidth(15),
                    ],
                  )),
            adjustHieght(19.h),
            // clock in clockot time and working hours
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Obx(() {
                  final dataNotEmpty = attendanceController.attendence.value
                          .attendance?.attendaceRecord?.first.loginTime !=
                      null;
                  return Expanded(
                    child: ClocksContainerWidget(
                      color: dataNotEmpty ? kblack : kGreyNormal,
                      text1: attendanceController.attendence.value.attendance
                              ?.attendaceRecord?.first.loginTime ??
                          peltAndPellController.toDaysPellAndPelt.value
                              .availablePellAndPelt?.loginTime ??
                          "00:00",
                      text2: 'Clock-In',
                      loading: attendanceController.attendenceLoading.value,
                    ),
                  );
                }),
                adjustWidth(10.w),
                Obx(() {
                  final dataNotEmpty = attendanceController.attendence.value
                          .attendance?.attendaceRecord?.last.logoutTime !=
                      null;
                  return Expanded(
                    child: ClocksContainerWidget(
                        color: dataNotEmpty ? kblack : kGreyNormal,
                        text1: attendanceController.attendence.value.attendance
                                ?.attendaceRecord?.last.logoutTime ??
                            peltAndPellController.toDaysPellAndPelt.value
                                .availablePellAndPelt?.logoutTime ??
                            '00:00',
                        text2: 'Clock-Out',
                        loading: attendanceController.attendenceLoading.value,
                        decoration: true),
                  );
                }),
                adjustWidth(10.w),
                Expanded(
                  child: ClocksContainerWidget(
                      text1:
                          '${attendanceController.workingHours.value.splitMapJoin(':', onMatch: (p0) => 'h:')}m',
                      useText: false,
                      text2: 'Working Hrs',
                      loading: attendanceController.attendenceLoading.value ||
                          attendanceController.isUserClockIn(),
                      color: attendanceController.isUserClockIn()
                          ? kblack
                          : kgrey),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class RealTimeTimeDateUpdation extends StatefulWidget {
  const RealTimeTimeDateUpdation({super.key});

  @override
  State<RealTimeTimeDateUpdation> createState() =>
      _RealTimeTimeDateUpdationState();
}

class _RealTimeTimeDateUpdationState extends State<RealTimeTimeDateUpdation> {
  late String time;
  late String date;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _updateTime(); // Initialize time immediately
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateTime();
    });
  }

  void _updateTime() {
    setState(() {
      time = DateFormat.Hm().format(DateTime.now()); // 24-hour format
      date = DateFormat('EEEE, d MMM').format(DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer.cancel(); // Cancel timer to prevent memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Text(
            time,
            style: Theme.of(context)
                .textTheme
                .displayMedium
                ?.copyWith(fontSize: 40.sp),
          ),
        ),
        SizedBox(height: 8.h),
        Center(
          child: Text(
            date,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontSize: 12.sp,
                ),
          ),
        ),
      ],
    );
  }
}
