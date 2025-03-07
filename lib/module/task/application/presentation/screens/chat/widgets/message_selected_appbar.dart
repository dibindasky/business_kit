import 'dart:math' as math;

import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/mentions/mentios_list_message_info.dart';
import 'package:bizkit/module/task/domain/model/task/get_task_responce/assigned_to_detail.dart';
import 'package:bizkit/packages/share/share_plus.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/copy_clipboard/copy_clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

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
      final show =
          // (chatController.selectedMessages.length == 1 &&
          //         chatController.selectedMessages.first.sender == false)
          //     ? false:
          chatController.selectedMessages.isNotEmpty;
      final bool sender = show
          ? (chatController.selectedMessages.first.sender ?? false)
          : false;
      final bool file = show &&
          chatController.selectedMessages.first.file != null &&
          (chatController.selectedMessages.first.file?.filePath != null);
      final mention = show &&
          (chatController.selectedMessages.first.mentions?.isNotEmpty ?? false);
      final text =
          show && chatController.selectedMessages.first.textMessage != null;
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
                if (sender && text)
                  InkWell(
                      onTap: () {
                        chatController.initializeMessageEdit();
                        GoRouter.of(context)
                            .pushNamed(Routes.taskEditMessgeChat);
                      },
                      child: const Icon(Icons.edit)),
                if (sender && text) adjustWidth(10),
                if (mention)
                  InkWell(
                      onTap: () {
                        final mentions =
                            chatController.selectedMessages.first.mentions ??
                                <AssignedToDetail>[];
                        showModalBottomSheet(
                          context: context,
                          enableDrag: true,
                          constraints: BoxConstraints(maxHeight: khieght * 0.7),
                          isDismissible: true,
                          showDragHandle: true,
                          backgroundColor:
                              Theme.of(context).scaffoldBackgroundColor,
                          builder: (context) =>
                              MentionsListMessageInfo(mentions: mentions),
                        );
                      },
                      child: const Icon(Icons.people)),
                if (mention) adjustWidth(10),
                if (text)
                  InkWell(
                      child: const Icon(Icons.copy_sharp),
                      onTap: () {
                        copyToClipboard(
                            text: chatController.selectedMessages.first
                                    .textMessage?.message ??
                                '',
                            context: context);
                        chatController.clearSelectedMessages();
                      }),
                if (text) adjustWidth(10),
                if (sender)
                  GestureDetector(
                      child: const Icon(Icons.delete),
                      onTap: () {
                        chatController.deleteMessage();
                      }),
                if (sender) adjustWidth(10),
                if (file)
                  InkWell(
                      onTap: () {
                        SharePlus.shareFileToOtherApps(chatController
                                .selectedMessages.first.file?.filePath ??
                            '');
                      },
                      child: const Icon(Icons.share)),
                if (file) adjustWidth(10),
              ]),
              duration: const Duration(milliseconds: 300)));
    });
  }
}
