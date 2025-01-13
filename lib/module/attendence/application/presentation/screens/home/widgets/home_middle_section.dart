import 'package:animate_do/animate_do.dart';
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
  AttendenceHomeMiddleSection({super.key});
  final controller = Get.find<AttendenceHomeConroller>();

  @override
  Widget build(BuildContext context) {
    var time = DateFormat.jm().format(DateTime.now());
    var date = DateFormat('EEEE, d MMM').format(DateTime.now());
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
                      controller.notifications[
                          controller.currentNotificationIndex.value],
                      key: ValueKey<int>(
                          controller.currentNotificationIndex.value),
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          fontSize: 13.sp,
                          color: Theme.of(context).colorScheme.surface)),
                ),
              ),
            ),
            adjustHieght(16.h),
            Center(
              child: Text(time,
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium
                      ?.copyWith(fontSize: 40.sp)),
            ),
            adjustHieght(8.h),
            Center(
              child: Text(date,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontSize: 13.sp,
                        color: Theme.of(context).colorScheme.secondary,
                      )),
            ),
            adjustHieght(19.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FadeIn(
                  animate: true,
                  child: AttendenceHSThreeCard(
                    width: 80,
                    height: 80,
                    imageUrl: attendenceBreakBtn,
                    onTap: () {
                      showBreakDialog(context: context);
                    },
                  ),
                ),
                FadeIn(
                  animate: true,
                  child: AttendenceHSThreeCard(
                    width: 130,
                    height: 130,
                    imageUrl: controller.clockIn.value
                        ? attendenceClockInBtn
                        : attendenceClockOutBtn,
                    onTap: () {
                      if (controller.clockIn.value) {
                        showTrunOnLocationDialog(context: context);
                      } else {
                        showClockOutSuccessDialog(
                          context: context,
                          attendenceHomeConroller: controller,
                        );
                      }
                    },
                  ),
                ),
                FadeIn(
                  animate: true,
                  child: AttendenceHSThreeCard(
                    width: 80,
                    height: 80,
                    imageUrl: attendenceLeaveBtn,
                    onTap: () {},
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Iconsax.location5,
                  size: 21,
                ),
                adjustWidth(5.w),
                Text('Zikrabyte Technologies',
                    style: Theme.of(context).textTheme.displaySmall),
              ],
            ),
            adjustHieght(19.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ClocksContainerWidget(
                  attendenceHomeConroller: controller,
                  imageUrl: clockImg,
                  text1: controller.clockIn.value ? '00:00' : '09:20',
                  text2: 'Clock-In',
                  decoration: controller.clockIn.value ? true : false,
                ),
                ClocksContainerWidget(
                  attendenceHomeConroller: controller,
                  imageUrl: afternoonClockImg,
                  text1: controller.clockIn.value ? '00:00' : '18:00',
                  text2: 'Clock-Out',
                  decoration: controller.clockIn.value ? false : true,
                ),
                ClocksContainerWidget(
                  attendenceHomeConroller: controller,
                  imageUrl: countDownClockImg,
                  text1: controller.clockIn.value ? '00h 00m' : '09h 23m',
                  text2: 'Working Hrs',
                  decoration: controller.clockIn.value ? false : false,
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
