import 'package:bizkit/module/attendence/application/controller/attendence/attendence_controller.dart';
import 'package:bizkit/utils/text_field/textform_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../../utils/constants/colors.dart';
import '../../../../../../../../utils/constants/constant.dart';
import '../../../../../../../../utils/widgets/event_button.dart';

class ShowBreakInDialog extends StatefulWidget {
  const ShowBreakInDialog({super.key, this.id});

  final String? id;

  @override
  ShowBreakInDialogSate createState() => ShowBreakInDialogSate();
}

class ShowBreakInDialogSate extends State<ShowBreakInDialog> {
  final controller = Get.find<AttendenceController>();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Confirm break in',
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
                    adjustHieght(16.h),
                    Obx(() => EventButton(
                          color: const LinearGradient(
                            colors: [kblack, kblack],
                          ),
                          text: controller.beakOutLoading.value
                              ? 'Processing...'
                              : 'Break In',
                          textColr: kwhite,
                          onTap: () async {
                            if (controller.beakOutLoading.value) return;
                            await controller
                                .markBreakIn(id: widget.id)
                                .then((v) {
                              GoRouter.of(context).pop();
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

showBreakInDialog({required BuildContext context, String? id}) {
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return ShowBreakInDialog(id: id);
    },
  );
}
