import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/utils/bottom_sheets/date_bottom_sheet.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:bizkit/utils/widgets/popup_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../../utils/constants/constant.dart';

class AttendencePPRequestToChangeScreen extends StatefulWidget {
  const AttendencePPRequestToChangeScreen({super.key});

  @override
  State<AttendencePPRequestToChangeScreen> createState() =>
      _AttendencePPRequestToChangeScreenState();
}

class _AttendencePPRequestToChangeScreenState
    extends State<AttendencePPRequestToChangeScreen> {
  final peltAndPellController = Get.find<PeltAndPellController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const PopupBackButton(
              title: 'PELT & PELL Request',
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15.0,
                  ),
                  child: Form(
                    key: peltAndPellController.fomrKeypeltAndPellReq,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 8,
                          ),
                          child: Text(
                            'Work Mode',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Card(
                          elevation: 0,
                          child: Obx(() => Container(
                                width: 320.w,
                                height: 45.h,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      color: peltAndPellController.peltOptionReq
                                                  .value.isEmpty &&
                                              peltAndPellController
                                                  .errorCheckReq.value
                                          ? kred
                                          : knill),
                                  borderRadius: kBorderRadius15,
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    isExpanded: true,
                                    icon: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15),
                                      child: Icon(
                                        Icons.keyboard_arrow_down_rounded,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                      ),
                                    ),
                                    hint: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 17),
                                      child: Text(
                                          peltAndPellController
                                                  .peltOptionReq.value.isEmpty
                                              ? 'PELT change request'
                                              : peltAndPellController
                                                  .peltOptionReq.value,
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall),
                                    ),
                                    items: peltAndPellWorkModes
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
                                      peltAndPellController
                                          .peltOptionReq.value = value!;
                                    },
                                  ),
                                ),
                              )),
                        ),
                        adjustHieght(5.h),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 8,
                          ),
                          child: Text(
                            'Reason',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Card(
                          elevation: 0,
                          child: Container(
                            width: 320.w,
                            height: 100.h,
                            decoration: BoxDecoration(
                              borderRadius: kBorderRadius5,
                            ),
                            child: TextFormField(
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return '';
                                }
                                return null;
                              },
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              controller:
                                  peltAndPellController.reasonController,
                              expands: true,
                              maxLines: null,
                              minLines: null,
                              maxLength: 150,
                              textCapitalization: TextCapitalization.sentences,
                              style: Theme.of(context).textTheme.displaySmall,
                              onTapOutside: (event) => WidgetsBinding
                                  .instance.focusManager.primaryFocus
                                  ?.unfocus(),
                              decoration: InputDecoration(
                                  fillColor: knill,
                                  border: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  hintText: 'Write here',
                                  hintStyle: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(color: kGreyNormal)),
                            ),
                          ),
                        ),
                        adjustHieght(15.h),
                        Row(
                          children: [
                            Expanded(
                                child: Padding(
                              padding:
                                  const EdgeInsets.only(left: 8.0, bottom: 5),
                              child: Text('From Date',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.bold)),
                            )),
                            Expanded(
                                child: Padding(
                              padding:
                                  const EdgeInsets.only(left: 8.0, bottom: 5),
                              child: Text(
                                'To Date',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ))
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: Row(
                            children: [
                              Expanded(
                                child: InkWell(
                                  onTap: () {
                                    showModalBottomSheet(
                                      context: context,
                                      isScrollControlled: true,
                                      builder: (BuildContext context) {
                                        return DatePickingBottomSheet(
                                          year: 0,
                                          last: 500,
                                          onPressed: (date) {
                                            setState(() {
                                              peltAndPellController
                                                  .fromDateController
                                                  .text = date;
                                            });
                                            // Navigator.pop(context);
                                          },
                                          datePicker: peltAndPellController
                                              .fromDateController,
                                        );
                                      },
                                    );
                                  },
                                  child: Obx(() => Container(
                                        padding: const EdgeInsets.only(
                                            left: 15, right: 15),
                                        height: 60,
                                        // width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: kwhite,
                                          // border: Border.all(color: klightgrey),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          border: Border.all(
                                              color: peltAndPellController
                                                          .fromDateController
                                                          .text
                                                          .isEmpty &&
                                                      peltAndPellController
                                                          .errorCheckReq.value
                                                  ? kred
                                                  : knill),
                                        ),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                peltAndPellController
                                                        .fromDateController
                                                        .text
                                                        .isEmpty
                                                    ? 'From Date'
                                                    : peltAndPellController
                                                        .fromDateController
                                                        .text,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall
                                                    ?.copyWith(
                                                        color: kGreyNormal),
                                              ),
                                            ),
                                          ],
                                        ),
                                      )),
                                ),
                              ),
                              kWidth10,
                              Expanded(
                                child: InkWell(
                                  onTap: () => showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    builder: (BuildContext context) {
                                      return DatePickingBottomSheet(
                                        year: 0,
                                        firstDate: peltAndPellController
                                                .fromDateController.text.isEmpty
                                            ? null
                                            : DateTimeFormater
                                                .convertStringToDateTime(
                                                    peltAndPellController
                                                        .fromDateController
                                                        .text),
                                        last: 500,
                                        onPressed: (date) {
                                          setState(() {
                                            peltAndPellController
                                                .toDateController.text = date;
                                          });
                                          // Navigator.pop(context);
                                        },
                                        datePicker: peltAndPellController
                                            .toDateController,
                                      );
                                    },
                                  ),
                                  child: Obx(() => Container(
                                        padding: const EdgeInsets.only(
                                            left: 15, right: 15),
                                        height: 60,
                                        // width: double.infinity,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              color: peltAndPellController
                                                          .toDateController
                                                          .text
                                                          .isEmpty &&
                                                      peltAndPellController
                                                          .errorCheckReq.value
                                                  ? kred
                                                  : knill),
                                          color: kwhite,
                                          // border: Border.all(color: klightgrey),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                peltAndPellController
                                                        .toDateController
                                                        .text
                                                        .isEmpty
                                                    ? 'To Date'
                                                    : peltAndPellController
                                                        .toDateController.text,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall
                                                    ?.copyWith(
                                                        color: kGreyNormal),
                                              ),
                                            ),
                                          ],
                                        ),
                                      )),
                                ),
                              ),
                            ],
                          ),
                        ),
                        adjustHieght(15.h),
                        Row(
                          children: [
                            Expanded(
                                child: Padding(
                              padding:
                                  const EdgeInsets.only(left: 8.0, bottom: 3),
                              child: Text('Login Time',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.bold)),
                            )),
                            Expanded(
                                child: Padding(
                              padding:
                                  const EdgeInsets.only(left: 8.0, bottom: 5),
                              child: Text(
                                'Logout Time',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ))
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () async {
                                  TimeOfDay? loginTime = await showTimePicker(
                                      context: context,
                                      initialTime: TimeOfDay.now());
                                  if (loginTime != null) {
                                    peltAndPellController.loginTimeReq.value =
                                        "${loginTime.hour.toString().padLeft(2, '0')}:${loginTime.minute.toString().padLeft(2, '0')}";
                                  }
                                },
                                child: Card(
                                  elevation: 0,
                                  child: Obx(() => Container(
                                        width: 320.w,
                                        height: 50.h,
                                        decoration: BoxDecoration(
                                          borderRadius: kBorderRadius15,
                                          border: Border.all(
                                              color: peltAndPellController
                                                          .loginTimeReq
                                                          .isEmpty &&
                                                      peltAndPellController
                                                          .errorCheckReq.value
                                                  ? kred
                                                  : knill),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 17),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Obx(() => Text(
                                                    peltAndPellController
                                                            .loginTimeReq
                                                            .value
                                                            .isNotEmpty
                                                        ? peltAndPellController
                                                            .loginTimeReq.value
                                                        : 'Login Time',
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .displaySmall
                                                        ?.copyWith(
                                                            color: kGreyNormal),
                                                  )),
                                            ],
                                          ),
                                        ),
                                      )),
                                ),
                              ),
                            ),
                            kWidth5,
                            Expanded(
                              child: GestureDetector(
                                onTap: () async {
                                  TimeOfDay? logoutTime = await showTimePicker(
                                      context: context,
                                      initialTime: TimeOfDay.now());
                                  if (logoutTime != null) {
                                    peltAndPellController.logoutTimeReq.value =
                                        "${logoutTime.hour.toString().padLeft(2, '0')}:${logoutTime.minute.toString().padLeft(2, '0')}";
                                  }
                                },
                                child: Card(
                                  elevation: 0,
                                  child: Obx(() => Container(
                                        width: 320.w,
                                        height: 50.h,
                                        decoration: BoxDecoration(
                                          borderRadius: kBorderRadius15,
                                          border: Border.all(
                                              color: peltAndPellController
                                                          .logoutTimeReq
                                                          .isEmpty &&
                                                      peltAndPellController
                                                          .errorCheckReq.value
                                                  ? kred
                                                  : knill),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 17),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Obx(() => Text(
                                                    peltAndPellController
                                                            .logoutTimeReq
                                                            .value
                                                            .isNotEmpty
                                                        ? peltAndPellController
                                                            .logoutTimeReq.value
                                                        : 'Logout Time',
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .displaySmall
                                                        ?.copyWith(
                                                            color: kGreyNormal),
                                                  )),
                                            ],
                                          ),
                                        ),
                                      )),
                                ),
                              ),
                            ),
                          ],
                        ),
                        adjustHieght(35.h),
                        Obx(() => Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                EventButton(
                                  borderRadius: 5,
                                  color: neonNewLinearGradient,
                                  textColr: kneon,
                                  outlineBorder: true,
                                  text: 'Cancel',
                                  outlineBorderClr: kneon,
                                  onTap: () {
                                    GoRouter.of(context).pop(context);
                                  },
                                ),
                                (peltAndPellController
                                        .pellAndPeltReqLoading.value)
                                    ? const LoadingAnimation()
                                    : EventButton(
                                        borderRadius: 5,
                                        color: neonNewLinearGradient,
                                        textColr: kwhite,
                                        showGradiant: false,
                                        outlineBorder: false,
                                        text: 'Request',
                                        onTap: () {
                                          peltAndPellController
                                              .peltAndPellRequest(context);
                                        },
                                      ),
                              ],
                            )),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
