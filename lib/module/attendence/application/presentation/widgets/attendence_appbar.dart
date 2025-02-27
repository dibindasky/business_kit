import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/module_manager/application/controller/auth_controller.dart';
import 'package:bizkit/module/module_manager/application/presentation/screen/account_switching/bottom_sheet/account_switching_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';

// import '../../../../../core/routes/routes.dart';
import '../../../../../utils/constants/colors.dart';

class AttendenceAppBar extends StatelessWidget {
  const AttendenceAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
              children: [
               Obx(
                  () => GestureDetector(
                    onTap: () => accountSwitchingBottomSheet(context),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            "Hello, ${authController.userName.value}",
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(fontSize: 16),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Icon(Icons.arrow_drop_down)
                      ],
                    ),
                  ),
                ), 
              
              ],
            ),
        ),
        GestureDetector(
          onTap: () {
            GoRouter.of(context).pushNamed(Routes.attendanceNotification);
          },
          child: Container(
            width: 45.w,
            height: 45.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: klightgrey),
              color: Theme.of(context).colorScheme.onTertiary,
            ),
            child: const Padding(
              padding: EdgeInsets.all(10),
              child: Center(
                child: Icon(
                  Iconsax.notification,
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
