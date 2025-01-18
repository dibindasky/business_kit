import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/chat_bubble/chat_bubble.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/current_location/current_location_card.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/file_message/file_message_card.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/poll/chat_poll_container.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/time_expence/time_expence_card.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/voice/voice_card.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/deleted_message_container.dart';
import 'package:bizkit/module/task/domain/model/chat/message.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ChatListView extends StatelessWidget {
  const ChatListView({
    super.key,
    required this.active,
  });

  final bool active;

  @override
  Widget build(BuildContext context) {
    final chatController = Get.find<ChatController>();
    return GetBuilder<ChatController>(
        id: 'chat',
        builder: (controller) {
          final length = chatController.messages.length +
              (chatController.loadMoreLoading.value ? 1 : 0);
          return SingleChildScrollView(
            reverse: true,
            controller: chatController.chatScrollController,
            child: Column(
              children: [
                ListView.separated(
                  reverse: true,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: length,
                  itemBuilder: (context, index) {
                    if (controller.loadMoreLoading.value &&
                        index == length - 1) {
                      return Container(
                        height: 15.h,
                        margin: EdgeInsets.symmetric(vertical: 5.h),
                        child: FittedBox(
                          child: Center(
                            child: CircularProgressIndicator(
                              strokeWidth: 5.h,
                            ),
                          ),
                        ),
                      );
                    }

                    Message message = chatController.messages[index];
                    bool showArrow = true;
                    if (index != 0 &&
                        index != chatController.messages.length - 1) {
                      if (message.sender ==
                          chatController.messages[index + 1].sender) {
                        showArrow = false;
                      }
                    }
                    // deleted message
                    if (message.deleted) {
                      return kempty;
                      // return DeletedChatMessageContainer(message: message);
                    }
                    // text message
                    if (message.textMessage != null) {
                      return ChatBubble(
                        showArrow: showArrow,
                        message: message,
                      );
                    }
                    // poll message
                    if (message.poll != null) {
                      return PollContainerChat(
                        message: message,
                        active: active,
                      );
                    }
                    // time or expence
                    if (message.timeExpence != null) {
                      return TimeAndExpenseCard(
                        message: message,
                      );
                    }
                    // file type
                    if (message.file != null) {
                      return FileMessageCard(message: message);
                    }
                    // current location
                    if (message.currentLocation != null) {
                      return CurrentLocationCard(message: message);
                    }
                    // voice message
                    if (message.voiceMessage != null) {
                      return VoiceMessageCard(message: message);
                    }
                    return Text(
                      'Unknown type',
                      style: Theme.of(context).textTheme.displaySmall,
                    );
                  },
                  separatorBuilder: (context, index) => adjustHieght(1),
                ),
                // text typing..
                Container(
                  height: 50,
                )
              ],
            ),
          );
        });
  }
}
