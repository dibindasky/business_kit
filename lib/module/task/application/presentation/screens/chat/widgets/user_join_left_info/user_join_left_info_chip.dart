import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:iconsax/iconsax.dart';

class UserJoinedOrLeft extends StatelessWidget {
  const UserJoinedOrLeft({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatController>(
      id: 'user_joined',
      builder: (controller) {
        if (controller.joinedUser?.value.name?.isNotEmpty ?? false) {
          return Align(
            alignment: Alignment.topCenter,
            child: FadeInDownBig(
              animate: true,
              from: 50,
              child: Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: kneon.withOpacity(0.3),
                  borderRadius: kBorderRadius10,
                  // boxShadow: [
                  //   BoxShadow(
                  //     color: Colors.black.withOpacity(0.2), // Shadow color
                  //     blurRadius: 10, // Spread radius
                  //     offset: const Offset(0, 5), // Offset in x and y direction
                  //   ),
                  // ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Iconsax.user_cirlce_add,
                      size: 14.sp,
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                    SizedBox(width: 10.w),
                    Flexible(
                      child: Text(
                        '${controller.joinedUser?.value.name ?? ''} joined the chat',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        } else if (controller.leftUser?.value.name?.isNotEmpty ?? false) {
          return Align(
            alignment: Alignment.topCenter,
            child: FadeInDownBig(
              from: 50,
              animate: true,
              child: Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: kneon.withOpacity(0.3),
                  borderRadius: kBorderRadius10,
                  // boxShadow: [
                  //   BoxShadow(
                  //     color: Colors.black.withOpacity(0.2), // Shadow color
                  //     blurRadius: 10, // Spread radius
                  //     offset: const Offset(0, 5), // Offset in x and y direction
                  //   ),
                  // ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Iconsax.user_minus,
                      size: 14.sp,
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                    SizedBox(width: 10.w),
                    Flexible(
                      child: Text(
                        '${controller.leftUser?.value.name ?? ''} left the chat',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

