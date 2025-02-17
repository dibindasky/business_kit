import 'dart:math' as math;

import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/preview_widgets/voice_preview_container.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/chat_list.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/chat_text_field.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/preview_widgets/preview_container_chat.dart';
import 'package:bizkit/module/task/application/presentation/widgets/no_access_task_error.dart';
import 'package:bizkit/module/task/domain/model/task/get_task_responce/assigned_to_detail.dart';
import 'package:bizkit/packages/share/share_plus.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/copy_clipboard/copy_clipboard.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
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
                                      if (!chatController.isRecording.value)
                                        const VoicePreviewChat(),
                                    ],
                                  ),
                                  const MentionListData(),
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

class MentionListData extends StatelessWidget {
  const MentionListData({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final chatController = Get.find<ChatController>();
    return Align(
      alignment: Alignment.bottomCenter,
      child: Obx(() => AnimatedContainer(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.symmetric(vertical: 10),
            height: chatController.showMentionList.isEmpty ? 0 : null,
            duration: const Duration(milliseconds: 500),
            decoration:
                BoxDecoration(borderRadius: kBorderRadius10, color: kwhite),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                chatController.showMentionList.length,
                (index) {
                  final user = chatController.showMentionList[index];
                  return GestureDetector(
                    onTap: () {
                      chatController.markMention(user);
                    },
                    child: Container(
                      color: kwhite,
                      padding: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 20),
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (index != 0)
                            const Divider(
                              thickness: 0.3,
                            ),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(user.name ?? "",
                                style:
                                    Theme.of(context).textTheme.displaySmall),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          )),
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
                  InkWell(onTap: () {}, child: const Icon(Icons.edit)),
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

class MentionsListMessageInfo extends StatelessWidget {
  const MentionsListMessageInfo({
    super.key,
    required this.mentions,
  });

  final List<AssignedToDetail> mentions;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'Mentions',
                style: Theme.of(context)
                    .textTheme
                    .displaySmall
                    ?.copyWith(fontSize: 14),
              )
            ],
          ),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: mentions.length,
              itemBuilder: (context, index) {
                final mention = mentions[index];
                return Card(
                  elevation: 0,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: kblack,
                        child: NetworkImageWithLoader(
                          mention.profilePicture ?? "",
                          radius: 50,
                          errorWidget: Text(
                            (((mention.name ?? '').length >= 2)
                                    ? mention.name?.substring(0, 2)
                                    : (mention.name ?? ''))!
                                .toUpperCase(),
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ),
                      title: Text(
                        mention.name ?? 'name',
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall
                            ?.copyWith(fontSize: 14),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
