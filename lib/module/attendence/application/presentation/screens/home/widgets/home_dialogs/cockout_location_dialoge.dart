import 'package:bizkit/module/attendence/application/controller/attendence/attendence_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/home_dialogs/clockout_success_dialog.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/home_dialogs/outside_or_office_dialog.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/clock_in_model/clock_in_model.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../utils/constants/constant.dart';

showClockOutOrTrunOnLocationDialog({required BuildContext context}) {
  final controller = Get.find<AttendenceController>();
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Obx(() => Text(
                  controller.currentLocation.value.isNotEmpty
                      ? 'Clock-Out'
                      : 'Enable Location',
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall
                      ?.copyWith(fontSize: 14.sp),
                )),
            GestureDetector(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: const CircleAvatar(
                radius: 20,
                backgroundColor: kblack,
                child: Icon(
                  Icons.close,
                  size: 18,
                  color: kwhite,
                ),
              ),
            )
          ],
        ),
        content: SizedBox(
          width: 300.w,
          height: 230.h,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [
              Stack(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        clockInLocationDialogimg,
                        width: 180,
                        height: 140,
                        fit: BoxFit.cover,
                      ),
                      adjustHieght(10.h),
                      Obx(() => Text(
                            controller.currentLocation.value.isNotEmpty
                                ? controller.currentLocation.value
                                : 'Enable Location for Seamless Attendance',
                            style: Theme.of(context).textTheme.displaySmall,
                            textAlign: TextAlign.center,
                          )),
                      adjustHieght(10.h),
                      Obx(() => controller.clockOutLoading.value
                          ? const LoadingAnimation()
                          : EventButton(
                              text: controller.locationFetchingLoading.value
                                  ? 'Fetching Location...'
                                  : controller.currentLocation.value.isNotEmpty
                                      ? 'Mark Clock-Out'
                                      : 'Trun on location',
                              textColr: kwhite,
                              onTap: () async {
                                if (controller.locationFetchingLoading.value ||
                                    controller.clockOutLoading.value) {
                                  return;
                                }
                                if (controller.currentLocation.value.isEmpty) {
                                  controller.fetchCurrentLocation();
                                } else {
                                  await controller.clockOut().then((v) {
                                    print('after login success -> $v');
                                    if (!v) {
                                      print('inside -> show error dialog');
                                      showOutSideOrOfficeDialog(
                                          context: context);
                                    } else {
                                      GoRouter.of(context).pop();
                                      showClockOutSuccessDialog(
                                          context: context);
                                    }
                                    // GoRouter.of(context).pop();
                                  });
                                }
                              },
                              width: double.infinity,
                              color: const LinearGradient(
                                colors: [
                                  kblack,
                                  kblack,
                                ],
                              ),
                            )),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
