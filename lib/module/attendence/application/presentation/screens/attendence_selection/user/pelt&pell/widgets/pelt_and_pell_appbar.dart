import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../../../../../core/routes/routes.dart';
import '../../../../../../controller/pelt_and_pell/pelt_and_pell_controller.dart';

class AttendencePeltAndPellAppbar extends StatelessWidget {
  final String title;

  const AttendencePeltAndPellAppbar({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final peltAndPellController = Get.find<PeltAndPellController>();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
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
              title,
              style: Theme.of(context).textTheme.displayMedium,
            )
          ],
        ),
        GestureDetector(
          onTap: () {
            GoRouter.of(context)
                .pushNamed(Routes.attendencePeltAndPellRequestChange);
            peltAndPellController.loginTimeReq.value = '';
            peltAndPellController.logoutTimeReq.value = '';
            peltAndPellController.fromDateController.text = '';
            peltAndPellController.toDateController.text = '';
            peltAndPellController.peltOptionReq.value = '';
            peltAndPellController.reasonController.text = '';
            peltAndPellController.errorCheckReq.value = false;
            peltAndPellController.pellAndPeltReqLoading.value = false;
          },
          child: Container(
            width: 45.w,
            height: 45.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: klightgrey),
              color: Theme.of(context).colorScheme.onTertiary,
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Center(
                child: Icon(
                  Iconsax.add,
                  color: Theme.of(context).primaryColor,
                  size: 20,
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}
