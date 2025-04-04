import 'package:bizkit/module/attendence/application/controller/attendence/attendence_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/create_task/widgets/container_textfield_dummy.dart';
import 'package:bizkit/utils/bottom_sheets/date_bottom_sheet.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/text_field/textform_field.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:lottie/lottie.dart';

lateLoginEarlyLogoutDialog({required BuildContext context}) {
  final controller = Get.find<AttendenceController>();
  controller.errorEarlylog.value = false;
  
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
            Obx(
              () => DropdownButton<String>(
                style: Theme.of(context)
                    .textTheme
                    .displaySmall
                    ?.copyWith(fontSize: 14.sp),
                value: controller.selectedRequestString.value,
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    controller.changeRequestSelection(newValue);
                  }
                },
                items: controller.logInoutRequests
                    .map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(
                      value,
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(fontSize: 14.sp),
                    ),
                  );
                }).toList(),
              ),
            ),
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
                Lottie.asset(exitLottieAnimation,
                    repeat: true,
                    fit: BoxFit.contain,
                    frameRate: const FrameRate(25),
                    height: 100.h),
                adjustHieght(10.h),
                Row(
                  children: [
                    Obx(() => Expanded(
                          flex: 3,
                          child: ContainerTextFieldDummy(
                            borderColor: (controller.errorEarlylog.value &&
                                    controller
                                        .earlyLoginLogoutDate.value.isEmpty)
                                ? kred
                                : kgrey,
                            backgroundColor: knill,
                            suffixIcon: Iconsax.calendar,
                            iconColor: Theme.of(context).primaryColor,
                            text: controller.earlyLoginLogoutDate.value.isEmpty
                                ? 'Date'
                                : controller.earlyLoginLogoutDate.value,
                            onTap: () {
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                scrollControlDisabledMaxHeightRatio: 1,
                                builder: (BuildContext context) {
                                  return DatePickingBottomSheet(
                                    datePicker: controller
                                        .earlyLoginLogoutDateController,
                                    initialDate: controller
                                            .earlyLoginLogoutDate.value.isEmpty
                                        ? DateTime.now()
                                        : DateTime.parse(controller
                                            .earlyLoginLogoutDate.value),
                                    onPressed: (value) {
                                      controller.earlyLoginLogoutDate.value =
                                          value;
                                    },
                                  );
                                },
                              );
                            },
                          ),
                        )),
                    adjustWidth(3),
                    Expanded(
                      flex: 2,
                      child: Obx(
                        () => ContainerTextFieldDummy(
                          borderColor: (controller.errorEarlylog.value &&
                                  controller.earlyLoginLogoutTime.value.isEmpty)
                              ? kred
                              : kgrey,
                          backgroundColor: knill,
                          suffixIcon: Iconsax.clock,
                          iconColor: Theme.of(context).primaryColor,
                          text: controller.earlyLoginLogoutTime.value.isEmpty
                              ? 'Time'
                              : controller.earlyLoginLogoutTime.value,
                          onTap: () async {
                            List<int> time =
                                controller.earlyLoginLogoutTime.value.isEmpty
                                    ? <int>[]
                                    : controller.earlyLoginLogoutTime.value
                                        .split(':')
                                        .map((e) => int.parse(e))
                                        .toList();
                            final selectedTime = await showTimePicker(
                              barrierDismissible: true,
                              context: context,
                              initialTime: time.isEmpty
                                  ? TimeOfDay.now()
                                  : TimeOfDay(
                                      hour: time.first, minute: time.last),
                            );
                            if (selectedTime != null) {
                              controller.earlyLoginLogoutTime.value =
                                  '${selectedTime.hour.toString().padLeft(2, '0')}:${selectedTime.minute.toString().padLeft(2, '0')}';
                            }
                          },
                        ),
                      ),
                    )
                  ],
                ),
                adjustHieght(5.h),
                Obx(
                  () => Form(
                    key: controller.reasonFormkey,
                    child: CustomTextFormField(
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      textCapitalization: TextCapitalization.sentences,
                      validate: Validate.notNull,
                      controller: controller.earlyLoginLogoutReasonController,
                      maxLines: 3,
                      maxlegth: 250,
                      labelText:
                          'Reason for ${controller.selectedRequestString.value}',
                    ),
                  ),
                ),
                adjustHieght(10.h),
                Obx(
                  () => EventButton(
                    text: controller.earlylogLoading.value
                        ? 'Sending Request...'
                        : 'Request ${controller.selectedRequestString.value}',
                    textColr: kwhite,
                    onTap: () {
                      controller.requestEarlyLateLog(context);
                    },
                    width: double.infinity,
                    color: const LinearGradient(
                      colors: [
                        kblack,
                        kblack,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
