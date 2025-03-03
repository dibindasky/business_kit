import 'dart:developer';

import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/chat_bubble/chat_bubble.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/current_location/current_location_card.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/file_message/file_message_card.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/next_action_date/next_action_date_card.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/poll/chat_poll_container.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/time_expence/time_expence_card.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/voice/voice_card.dart';
import 'package:bizkit/module/task/domain/model/chat/message.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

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
            return SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: khieght * 0.6,
                    width: double.infinity,
                    child: Lottie.asset('asset/module/task/chat_empty.json',
                        repeat: false, fit: BoxFit.contain, height: 10.h),
                  ),
                  adjustHieght(20.h),
                  Text(
                    'Welcome to the Conversation!',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  adjustHieght(8.h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      'Start your discussion, share files, or collaborate with your team.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(color: kGreyNormal),
                    ),
                  ),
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
                    log(
                        'message - index => $index => ${chatController.messages[index].toJson()}');
                    if (controller.loadMoreLoading.value &&
                        index >= length - 1) {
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
                    // deleted message
                    if (message.deleted) {
                      return kempty;
                      // return DeletedChatMessageContainer(message: message);
                    }
                    return Column(
                      children: [
                        Visibility(
                            visible: chatController
                                    .dateRangeSetter[
                                        DateTimeFormater.getDateByDayMonthYear(
                                            message.timestamp ?? '')]
                                    ?.id ==
                                message.localId,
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
                                  margin: const EdgeInsets.only(
                                      top: 0, left: 5, right: 5),
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 2, horizontal: 5),
                                  child: Text(
                                    DateTimeFormater.formatDateForChat(
                                        message.timestamp),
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
                            // next action date
                            if (message.nextActionDate != null) {
                              return NextActionDateCard(message: message);
                              return Container(
                                width: kwidth * 0.8,
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                    color: klightGrey,
                                    borderRadius: kBorderRadius5,
                                    border:
                                        Border.all(width: 0.3, color: kgrey)),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Text('Next action date : ',
                                            style: textThinStyle1.copyWith(
                                                fontSize: 10.sp,
                                                color: kblack)),
                                        Text(message.nextActionDate?.date ?? '',
                                            style: textThinStyle1.copyWith(
                                                fontSize: 12.sp,
                                                color: kblack)),
                                      ],
                                    ),
                                    const Divider(
                                      thickness: 0.3,
                                      color: kgrey,
                                      height: 2,
                                    ),
                                    Text(
                                        message.nextActionDate?.description ??
                                            '',
                                        style: textThinStyle1.copyWith(
                                            fontSize: 9.sp, color: kblack)),
                                  ],
                                ),
                              );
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
                        duration: const Duration(milliseconds: 300),
                        height: chatController.userTyping?.value.userId !=
                                    null ||
                                chatController.userRecording?.value.userId !=
                                    null
                            ? 30
                            : 0,
                        child: SizedBox(
                          child: chatController.userTyping?.value.userId !=
                                      null ||
                                  chatController.userRecording?.value.userId !=
                                      null
                              ? Row(
                                  children: [
                                    SizedBox(
                                      height: 30,
                                      width: 30,
                                      child: NetworkImageWithLoader(
                                        chatController.userTyping?.value
                                                    .profilePicture !=
                                                null
                                            ? (chatController.userTyping?.value
                                                    .profilePicture ??
                                                '')
                                            : (chatController.userRecording
                                                    ?.value.profilePicture ??
                                                ''),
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
                                        child: chatController
                                                    .userTyping?.value.userId !=
                                                null
                                            ? const LoadingTypingAnimation()
                                            : const LoadingAudioAnimation())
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
