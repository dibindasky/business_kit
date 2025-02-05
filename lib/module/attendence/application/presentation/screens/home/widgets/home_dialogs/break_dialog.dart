import 'package:bizkit/module/attendence/application/controller/attendence/attendence_controller.dart';
import 'package:bizkit/utils/text_field/textform_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../utils/constants/constant.dart';
import '../../../../../../../../utils/widgets/event_button.dart';

class ShowBreakDialog extends StatefulWidget {
  const ShowBreakDialog({super.key});

  @override
  ShowBreakDialogSate createState() => ShowBreakDialogSate();
}

class ShowBreakDialogSate extends State<ShowBreakDialog> {
  String? _selectedModeOfWork;
  final FocusNode _focusNode = FocusNode();
  final controller = Get.find<AttendenceController>();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'What kind of break ?',
            style: Theme.of(context)
                .textTheme
                .displaySmall
                ?.copyWith(fontSize: 14.sp),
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
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      content: SizedBox(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                Column(
                  children: [
                    Image.asset(
                      takeBreakDialogimg,
                      width: 250,
                      height: 150,
                      fit: BoxFit.cover,
                    ),
                    adjustHieght(10.h),
                    Card(
                      elevation: 0,
                      child: Container(
                        width: 290.w,
                        height: 40.h,
                        decoration: BoxDecoration(
                          // color: lightColr,
                          borderRadius: kBorderRadius5,
                        ),
                        child: DropdownButtonHideUnderline(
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
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              child: Text(
                                _selectedModeOfWork ?? 'What kind of break ?',
                                style: Theme.of(context).textTheme.displaySmall,
                              ),
                            ),
                            items: <String>[
                              'Coffee break',
                              'Lunch break',
                              'Casual break',
                              'Other'
                            ].map<DropdownMenuItem<String>>((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(
                                  value,
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                              );
                            }).toList(),
                            onChanged: (String? value) {
                              setState(() {
                                _selectedModeOfWork = value;
                                Future.delayed(
                                  const Duration(seconds: 1),
                                  () {
                                    if (value == 'Other') {
                                      FocusScope.of(context)
                                          .requestFocus(_focusNode);
                                    }
                                  },
                                );
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                    if (_selectedModeOfWork == 'Other')
                      Form(
                        key: controller.formkey,
                        child: CustomTextFormField(
                          controller: controller.breakLabelController,
                          labelText: 'What king of break?',
                          validate: Validate.notNull,
                        ),
                      ),
                    adjustHieght(16.h),
                    if (_selectedModeOfWork != null)
                      Obx(() => EventButton(
                            color: const LinearGradient(
                              colors: [kblack, kblack],
                            ),
                            text: controller.beakOutLoading.value
                                ? 'Processing...'
                                : 'Apply',
                            textColr: kwhite,
                            onTap: () async {
                              if (controller.beakOutLoading.value) return;
                              await controller
                                  .markBreakOut(_selectedModeOfWork)
                                  .then((v) {
                                if (v == null) {
                                  return;
                                } else if (v) {
                                  GoRouter.of(context).pop();
                                }
                              });
                            },
                            width: 300.w,
                          )),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

showBreakDialog({required BuildContext context}) {
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return const ShowBreakDialog();
    },
  );
}
