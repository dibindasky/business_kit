import 'package:bizkit/module/attendence/application/controller/attendence/attendence_controller.dart';
import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/home_dialogs/outside_or_office_dialog.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/text_field/textform_field.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../utils/constants/constant.dart';

showClockInOrTrunOnLocationDialog({required BuildContext context}) {
  final controller = Get.find<AttendenceController>();
  final pellAndPeltController = Get.find<PeltAndPellController>();
  controller.lateReasonClockinController.text = '';
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      final showReason = controller.attendence.value.showLateReasonField() &&
          pellAndPeltController.toDaysPellAndPelt.value.showLateReasonField();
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
                      ? 'Clock-In'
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
        content: SingleChildScrollView(
          child: SizedBox(
            width: 300.w,
            // height: 230.h,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          clockInLocationDialogimg,
                          width: 180,
                          height: 140,
                          fit: BoxFit.cover,
                        ),
                        Obx(
                          () => Card(
                            elevation: 0,
                            child: Container(
                              width: 290.w,
                              height: 40.h,
                              decoration: BoxDecoration(
                                  borderRadius: kBorderRadius5,
                                  border: controller.selectedWorkModeError.value
                                      ? Border.all(color: kred, width: 1)
                                      : null),
                              child: Obx(
                                () => DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                  isExpanded: true,
                                  icon: const Padding(
                                    padding: EdgeInsets.only(right: 5),
                                    child: Icon(
                                      Icons.arrow_drop_down,
                                      color: kblack,
                                    ),
                                  ),
                                  hint: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16),
                                    child: Text(
                                      controller.selectedWorkMode.value.isEmpty
                                          ? 'Select Work Mode'
                                          : controller.selectedWorkMode.value,
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall,
                                    ),
                                  ),
                                  items: controller.workModes
                                      .map<DropdownMenuItem<String>>(
                                          (String value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Text(
                                        value,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (String? value) {
                                    controller
                                        .changeWorkModeSelection(value ?? '');
                                  },
                                )),
                              ),
                            ),
                          ),
                        ),
                        Obx(
                          () => controller.selectedWorkModeError.value
                              ? Text(
                                  'Choose work mode',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(color: kred),
                                  textAlign: TextAlign.center,
                                )
                              : kempty,
                        ),
                        if (showReason) adjustHieght(10.h),
                        if (showReason)
                          CustomTextFormField(
                            controller: controller.lateReasonClockinController,
                            maxlegth: 250,
                            labelText: 'Late Login Reason',
                            maxLines: 3,
                            textCapitalization: TextCapitalization.sentences,
                          ),
                        adjustHieght(10.h),
                        Obx(
                          () => Text(
                            controller.currentLocation.value.isNotEmpty
                                ? controller.currentLocation.value
                                : 'Enable Location To Mark Attendance',
                            style: Theme.of(context).textTheme.displaySmall,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        adjustHieght(10.h),
                        Obx(() => controller.clockInLoading.value
                            ? const LoadingAnimation()
                            : EventButton(
                                text: controller.locationFetchingLoading.value
                                    ? 'Fetching Location...'
                                    : controller
                                            .currentLocation.value.isNotEmpty
                                        ? 'Mark Clock-In'
                                        : 'Trun on location',
                                textColr: kwhite,
                                onTap: () async {
                                  FocusScope.of(context).unfocus();
                                  if (controller
                                          .locationFetchingLoading.value ||
                                      controller.clockInLoading.value) {
                                    return;
                                  }
                                  if (controller
                                      .currentLocation.value.isEmpty) {
                                    controller.fetchCurrentLocation();
                                  } else if (controller
                                      .selectedWorkMode.isEmpty) {
                                    controller.selectedWorkModeError.value =
                                        true;
                                  } else {
                                    await controller.clockIn().then((v) {
                                      if (v != null && !v) {
                                        showOutSideOrOfficeDialog(
                                            context: context);
                                      } else {
                                        GoRouter.of(context).pop();
                                      }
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
        ),
      );
    },
  );
}
