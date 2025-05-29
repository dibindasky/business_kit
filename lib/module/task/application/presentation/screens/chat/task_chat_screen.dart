import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/preview_widgets/voice_preview_container.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/chat_list.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/chat_text_field.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/preview_widgets/preview_container_chat.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/mentions/mention_selection_list.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/message_selected_appbar.dart';
import 'package:bizkit/module/task/application/presentation/widgets/no_access_task_error.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:go_router/go_router.dart';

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
      canPop: chatController.selectedMessages.isNotEmpty,
      onPopInvoked: (didPop) {
        if (chatController.selectedMessages.isNotEmpty) {
          chatController.clearSelectedMessages();
          print('chat selection clear ()=> ');
        } else {
          chatController.closeConnetion(context);
          GoRouter.of(context).pop();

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
                                            // if any images selected for send it will show.. otherwise show chat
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
