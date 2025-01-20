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
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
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
          if (controller.noMessage.value) {
            return Align(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 300,
                    width: double.infinity,
                    // child: Column(
                    //   children: [
                    //     Image.asset('asset/module/task/chat_welcome_image.jpg'),
                    //     Text('')
                    //   ]
                    // ),
                    decoration: const BoxDecoration(
                      // color: kred,
                      image: DecorationImage(
                        image: AssetImage(
                            'asset/module/task/chat_welcome_image.jpg'),
                      ),
                    ),
                  ),
                  Text('Welcome',
                      style: Theme.of(context).textTheme.displaySmall)
                ],
              ),
            );
          }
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
                    return Column(
                      children: [
                        Visibility(
                            visible: !message.isIndicator,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Container(height: 0.2, color: kgrey),
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                      color: klightGrey,
                                      border: Border.all(width: 0.3),
                                      borderRadius: kBorderRadius10),
                                  margin: const EdgeInsets.only(top: 5),
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 2, horizontal: 5),
                                  child: Text(
                                    'Today',
                                    style: textThinStyle1.copyWith(
                                        fontSize: 8.sp, color: kblack),
                                  ),
                                ),
                                Expanded(
                                  child: Container(height: 0.2, color: kgrey),
                                ),
                              ],
                            )),
                        Builder(
                          builder: (context) {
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
                        ),
                      ],
                    );
                  },
                  separatorBuilder: (context, index) => adjustHieght(1),
                ),
                // text typing..
                Obx(() => Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 300),
                        height: chatController.userTyping?.value.userId != null
                            ? 30
                            : 0,
                        child: SizedBox(
                          child: chatController.userTyping?.value.userId != null
                              ? Row(
                                  children: [
                                    SizedBox(
                                      height: 30,
                                      width: 30,
                                      child: NetworkImageWithLoader(
                                        chatController.userTyping?.value
                                                .profilePicture ??
                                            '',
                                        errorWidget: CircleAvatar(
                                            radius: 16,
                                            backgroundColor: kblack,
                                            child: Text(
                                              chatController.userTyping?.value
                                                          .name?.isNotEmpty ==
                                                      true
                                                  ? chatController
                                                      .userTyping!.value.name!
                                                      .substring(0, 2)
                                                  : '',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleSmall
                                                  ?.copyWith(color: kwhite),
                                            )),
                                      ),
                                    ),
                                    kWidth10,
                                    SizedBox(
                                        width: 30,
                                        height: 30,
                                        child: LoadingAnimation())
                                  ],
                                )
                              : null,
                        ),
                      ),
                    ))
              ],
            ),
          );
        });
  }
}
