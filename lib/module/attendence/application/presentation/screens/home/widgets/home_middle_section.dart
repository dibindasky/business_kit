import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/attendence/attendence_controller.dart';
import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/clocks_widget.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/three_cards.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';

import '../../../../../../../utils/constants/colors.dart';
import '../../../../controller/home/home_controller.dart';
import 'home_dialogs/break_dialog.dart';
import 'home_dialogs/clockout_success_dialog.dart';
import 'home_dialogs/location_dialog.dart';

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
            Center(
              child: Obx(
                () => FadeIn(
                  animate: true,
                  child: Text(
                    attendaceHomeController.notifications[
                        attendaceHomeController.currentNotificationIndex.value],
                    key: ValueKey<int>(
                        attendaceHomeController.currentNotificationIndex.value),
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          fontSize: 13.sp,
                          color: Theme.of(context).colorScheme.surface,
                        ),
                  ),
                ),
              ),
            ),
            adjustHieght(16.h),
            const RealTimeTimeDateUpdation(),
            adjustHieght(19.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // break
                FadeIn(
                  animate: true,
                  child: AttendenceHSThreeCard(
                    width: 75,
                    height: 75,
                    imageUrl: attendenceBreakBtn,
                    onTap: () {
                      showBreakDialog(context: context);
                    },
                  ),
                ), 
                // clock in, clock out
                FadeIn(
                  animate: true,
                  child: AttendenceHSThreeCard(
                    width: 110,
                    height: 110,
                    imageUrl: attendaceHomeController.clockIn.value
                        ? attendenceClockInBtn
                        : attendenceClockOutBtn,
                    onTap: () {
                      if (attendaceHomeController.clockIn.value) {
                        showTrunOnLocationDialog(context: context);
                      } else {
                        showClockOutSuccessDialog(
                          context: context,
                          attendenceHomeConroller: attendaceHomeController,
                        );
                      }
                    },
                  ),
                ),
                // early leave or login
                FadeIn(
                  animate: true,
                  child: AttendenceHSThreeCard(
                    width: 75,
                    height: 75,
                    imageUrl: attendenceLeaveBtn,
                    onTap: () {},
                  ),
                ),
              ],
            ),
            Obx(() => attendanceController.locationFetchingLoading.value
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Bounce(
                          infinite: true, child: const Icon(Iconsax.location)),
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      adjustWidth(30),
                      const Icon(
                        Icons.location_on,
                        // size: 20,
                      ),
                      adjustWidth(5.w),
                      Flexible(
                        child: Text(attendanceController.currentLocation.value,
                            textAlign: TextAlign.center,
                            maxLines: 5,
                            style: Theme.of(context).textTheme.displaySmall),
                      ),
                      adjustWidth(10),
                    ],
                  )),
            adjustHieght(19.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Obx(() {
                  final dataNotEmpty = attendanceController
                          .attendence.value.attendance?.loginTime !=
                      null;
                  return ClocksContainerWidget(
                    color: dataNotEmpty ? null : kGreyNormal,
                    imageUrl: clockImg,
                    text1: attendanceController
                            .attendence.value.attendance?.loginTime ??
                        "00:00",
                    text2: 'Clock-In',
                    decoration:
                        attendaceHomeController.clockIn.value ? true : false,
                  );
                }),
                Obx(() => ClocksContainerWidget(
                    color: attendanceController
                                .attendence.value.attendance?.logoutTime !=
                            null
                        ? null
                        : kGreyNormal,
                    imageUrl: afternoonClockImg,
                    text1: attendanceController
                            .attendence.value.attendance?.logoutTime ??
                        peltAndPellController.toDaysPellAndPelt.value
                            .availablePellAndPelt?.logoutTime ??
                        '--:--',
                    text2: 'Clock-Out',
                    decoration: true)),
                ClocksContainerWidget(
                  imageUrl: countDownClockImg,
                  text1: attendaceHomeController.clockIn.value
                      ? '00h 00m'
                      : '09h 23m',
                  text2: 'Working Hrs',
                  decoration:
                      attendaceHomeController.clockIn.value ? false : false,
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
      time = DateFormat.jm().format(DateTime.now());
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
                ?.copyWith(fontSize: 30.sp),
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
