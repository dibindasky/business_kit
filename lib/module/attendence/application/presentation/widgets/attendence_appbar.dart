import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/controller/notifications/attendance_notification.dart';
import 'package:bizkit/module/module_manager/application/controller/access/access_controller.dart';
import 'package:bizkit/module/module_manager/application/controller/auth_controller.dart';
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
    final accessController = Get.find<AccessController>();
    final notificationController = Get.find<AttendanceNotificationController>();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Obx(() => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    accessController.isUser()
                        ? 'User Account'
                        : 'Enterprise Account',
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(fontSize: 16),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    authController.companyName.value,
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(color: kgrey),
                  )
                ],
              )),
        ),
        GestureDetector(
          onTap: () {
            GoRouter.of(context).pushNamed(Routes.attendanceNotification);
          },
          child: Obx(
            () => Badge(
              isLabelVisible:
                  notificationController.attendanceNotifications.isNotEmpty,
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
            ),
          ),
        )
      ],
    );
  }
}
