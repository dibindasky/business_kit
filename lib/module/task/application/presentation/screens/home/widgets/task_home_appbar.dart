import 'dart:math' as math;

import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/module_manager/application/controller/access/access_controller.dart';
import 'package:bizkit/module/module_manager/application/controller/auth_controller.dart';
import 'package:bizkit/module/module_manager/application/controller/internet_controller.dart';
import 'package:bizkit/module/module_manager/application/presentation/screen/account_switching/bottom_sheet/account_switching_sheet.dart';
import 'package:bizkit/module/task/application/controller/chat/message_count_controller.dart';
import 'package:bizkit/module/task/application/controller/home_controller/home_controller.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class TaskHomeAppBar extends StatelessWidget {
  const TaskHomeAppBar({
    super.key,
    required this.authController,
  });

  final AuthenticationController authController;

  @override
  Widget build(BuildContext context) {
    final taskController = Get.find<CreateTaskController>();
    final notificationController = Get.find<MessageCountController>();
    final accessController = Get.find<AccessController>();
    final internetConnectinController =
        Get.find<InternetConnectionController>();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 0),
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
        ),
        Row(
          children: [
            GestureDetector(
              onTap: () {
                if (internetConnectinController.isConnectedToInternet.value) {
                  GoRouter.of(context).pushNamed(Routes.taskTabNotification);
                  taskController.fetchReceivedRequests();
                } else {
                  showCustomToast(
                    message:
                        'You must be online to access the requests section. Please check your internet connection.',
                    backgroundColor: kred,
                  );
                }
              },
              child: Container(
                width: 45.w,
                height: 45.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: klightgrey),
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
                child: Obx(
                  () => Center(
                    child: Badge(
                      isLabelVisible:
                          taskController.receivedRequests.isNotEmpty,
                      child: const Icon(
                        Iconsax.personalcard,
                        size: 21,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            adjustWidth(9.w),
            GestureDetector(
              onTap: () {
                GoRouter.of(context).pushNamed(Routes.taskNotification);
                notificationController.viewed.value = false;
              },
              child: Container(
                width: 45.w,
                height: 45.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: klightgrey),
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
                child: Obx(
                  () => Center(
                    child: Badge(
                      isLabelVisible: notificationController.viewed.value,
                      child: const Icon(
                        Iconsax.notification,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            adjustWidth(3.w),
          ],
        )
      ],
    );
  }
}
