import 'dart:math' as math;

import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/preview_widgets/voice_preview_container.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/chat_list.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/chat_text_field.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/preview_widgets/preview_container_chat.dart';
import 'package:bizkit/module/task/application/presentation/widgets/no_access_task_error.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class ScreenTaskChat extends StatelessWidget {
  const ScreenTaskChat({
    super.key,
    required this.active,
    required this.taskTitle,
  });

  final bool active;
  final String taskTitle;

  @override
  Widget build(BuildContext context) {
    final chatController = Get.find<ChatController>();
    return PopScope(
      canPop: true,
      onPopInvoked: (didPop) {
        if (didPop) {
          chatController.closeConnetion(context);
          return;
        }
      },
      child: Obx(
        () {
          return Scaffold(
            backgroundColor: Get.isDarkMode ? kblack : kdarkOffWhite,
            body: SafeArea(
              child: chatController.connectionLoading.value
                  ? const Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                      ),
                    )
                  : Get.find<CreateTaskController>().accessDeninedError.value
                      ? Column(
                          children: [
                            MessageSelectedAppbar(
                                chatController: chatController,
                                taskTitle: taskTitle),
                            const Divider(
                              thickness: 1,
                              color: kGrayLight,
                            ),
                            const NoAccessErrorTaskWidget(),
                          ],
                        )
                      : Column(
                          children: [
                            MessageSelectedAppbar(
                                chatController: chatController,
                                taskTitle: taskTitle),

                            const Divider(
                              thickness: 1,
                              color: kGrayLight,
                            ),

                            // adjustHieght(5.h),
                            Expanded(
                              child: Stack(
                                children: [
                                  Column(
                                    children: [
                                      Expanded(
                                        child: Obx(
                                          () {
                                            return chatController
                                                    .loadedImages.isNotEmpty
                                                ? const PreviewContainer()
                                                : ChatListView(active: active);
                                            // for users join and left pop up messages...
                                            // :Stack(
                                            //     children: [
                                            //       ChatListView(active: active),
                                            //       const UserJoinedOrLeft(),
                                            //     ],
                                            //   );
                                          },
                                        ),
                                      ),
                                      // adjustHieght(5.h),
                                      const VoicePreviewChat(),
                                    ],
                                  ),
                                  Align(
                                    alignment: Alignment.bottomCenter,
                                    child: Obx(() => AnimatedContainer(
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 20),
                                              padding: const EdgeInsets.symmetric(vertical: 10),
                                          height: chatController
                                                  .showMensionList.isEmpty
                                              ? 0
                                              : null,
                                          duration:
                                              const Duration(milliseconds: 500),
                                          decoration: BoxDecoration(
                                              borderRadius: kBorderRadius10,
                                              color: kwhite),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: List.generate(
                                              chatController
                                                  .showMensionList.length,
                                              (index) {
                                                final user = chatController
                                                    .showMensionList[index];
                                                return GestureDetector(
                                                  onTap: (){
                                                    chatController.markMention(user);
                                                  },
                                                  child: Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                            vertical: 5,
                                                            horizontal: 20),
                                                    margin: const EdgeInsets.symmetric(
                                                        horizontal: 20),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        if (index != 0)
                                                          const Divider(
                                                            thickness: 0.3,
                                                          ),
                                                        Align(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          child: Text(
                                                              user.name ?? "",
                                                              style: Theme.of(
                                                                      context)
                                                                  .textTheme
                                                                  .displaySmall),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        )),
                                  ),
                                ],
                              ),
                            ),
                            active ? const ChatTextfieldContainer() : kempty,
                          ],
                        ),
            ),
          );
        },
      ),
    );
  }
}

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

class MessageSelectedAppbar extends StatelessWidget {
  const MessageSelectedAppbar({
    super.key,
    required this.chatController,
    required this.taskTitle,
  });

  final ChatController chatController;
  final String taskTitle;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final show = (chatController.selectedMessages.length == 1 &&
              chatController.selectedMessages.first.sender == false)
          ? false
          : chatController.selectedMessages.isNotEmpty;
      return Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 6.h),
          child: AnimatedCrossFade(
              crossFadeState: !show &&
                      Get.find<CreateTaskController>().accessDeninedError.value
                  ? CrossFadeState.showFirst
                  : show
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
              firstChild: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () {
                      GoRouter.of(context).pop();
                      // chatController.closeConnetion(context);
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
                  adjustWidth(10.w),
                  Flexible(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          taskTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(fontSize: 15),
                        ),
                        Obx(() => chatController.messageLoadedLoading.value
                            ? Flash(
                                animate: true,
                                infinite: true,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // Rotating Sync icon using TweenAnimationBuilder
                                    TweenAnimationBuilder(
                                      tween: Tween<double>(
                                          begin: 0, end: 2 * math.pi),
                                      duration: const Duration(seconds: 1),
                                      builder: (context, double angle, child) {
                                        return Transform.rotate(
                                          angle: angle,
                                          child: const Icon(
                                            Icons.sync,
                                            size: 15,
                                          ),
                                        );
                                      },
                                      onEnd: () {},
                                    ),
                                    const SizedBox(width: 8),
                                    Text('Connecting ...',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall),
                                  ],
                                ),
                              )
                            : SizedBox(
                                height: 20,
                                // width: 50.w,
                                child: FadeIn(
                                  animate: true,
                                  child: Obx(() => Text(
                                        overflow: TextOverflow.ellipsis,
                                        chatController.chatOnlineUsers
                                            .map((user) => user.name ?? '')
                                            .join(
                                              ' | ',
                                            ),
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                      )),
                                ),
                              ))
                      ],
                    ),
                  ),
                ],
              ),
              secondChild: Row(children: [
                GestureDetector(
                  onTap: () {
                    chatController.clearSelectedMessages();
                  },
                  child: CircleAvatar(
                    backgroundColor: Theme.of(context).colorScheme.onPrimary,
                    child: Icon(
                      Icons.close,
                      size: 18.sp,
                      color: Theme.of(context).colorScheme.onTertiary,
                    ),
                  ),
                ),
                adjustWidth(10.w),
                Text(
                  "${chatController.selectedMessages.length} Selected",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall
                      ?.copyWith(fontSize: 15),
                ),
                const Spacer(),
                GestureDetector(
                    child: const Icon(Icons.delete),
                    onTap: () {
                      chatController.deleteMessage();
                    })
              ]),
              duration: const Duration(milliseconds: 300)));
    });
  }
}
