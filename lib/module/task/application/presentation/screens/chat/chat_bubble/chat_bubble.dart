import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/mentions/mentions_text.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/reaction/message_reaction.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/message_read_marker.dart';
import 'package:bizkit/module/task/domain/model/chat/message.dart';
import 'package:bizkit/utils/clipper/chat_clipper.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ChatBubble extends StatelessWidget {
  final Message message;
  final bool showArrow;
  final bool fromEdit;

  const ChatBubble({
    super.key,
    required this.message,
    this.showArrow = true,
    this.fromEdit = false,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatController>(
      id: message.localId ?? "",
      builder: (controller) {
        bool selected = controller.selectedMessages
                .indexWhere((t) => t.localId == this.message.localId) !=
            -1;
        final message = this.message.textMessage!;
        final bool showCol = (message.message ?? '').length > 15;
        List<Widget> data = [
          ColoredMentionsText(
            message: message.message ?? '',
            mentionIndices: this.message.mentionIndexes,
            textStyle:
                textStyle1.copyWith(color: message.sender ? kwhite : kblack),
          ),
          // Text(
          //   message.message ?? '',
          //   style: textStyle1.copyWith(color: message.sender ? kwhite : kblack),
          // ),
          showCol ? kempty : adjustWidth(8.w),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (this.message.isEdited)
                Text(
                  'Edited ',
                  style: textStyle1.copyWith(
                    color: message.sender ? kgrey : kblack,
                    fontSize: 8.sp,
                  ),
                ),
              Text(
                DateTimeFormater.formatTimeAMPM(message.timestamp),
                style: textStyle1.copyWith(
                  color: message.sender ? kgrey : kblack,
                  fontSize: 8.sp,
                ),
              ),
              message.sender ? adjustWidth(5.w) : kempty,
              message.sender
                  ? MessageReadMarker(
                      message: this.message,
                      read: message.readByAll,
                      pending: (message.messageId?.isEmpty ?? true))
                  : kempty
            ],
          ),
        ];
        return GestureDetector(
          onLongPress: () {
            controller.selectOrUnselectMessage(message: this.message);
          },
          onTap: () {
            if (controller.selectedMessages.isNotEmpty) {
              controller.selectOrUnselectMessage(message: this.message);
            }
          },
          child: FadeIn(
            animate: true,
            child: ColoredBox(
              color: selected ? kneon.withOpacity(0.4) : knill,
              child: Align(
                alignment: message.sender
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.0.w),
                  child: MessageWithReactions(
                    message: this.message,
                    sender: message.sender,
                    showReactionButton: fromEdit
                        ? false
                        : (selected &&
                            (controller.selectedMessages.length == 1)),
                    onReactionSelected: (value) {},
                    child: Padding(
                      padding: EdgeInsets.only(
                          top: 5.0.w,
                          bottom: 0.w,
                          left: message.sender ? 50.w : 0.w,
                          right: !message.sender ? 50.w : 0.w),
                      child: ClipPath(
                        clipper: ChatBubbleClipper(
                            isSender: message.sender, showArrow: showArrow),
                        child: Container(
                            color: message.sender ? kneonShade2 : kwhite,
                            padding: EdgeInsets.only(
                                left: message.sender ? 10.w : 20.w,
                                right: !message.sender ? 10.w : 20.w,
                                top: 5.w,
                                bottom: 5.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                message.sender
                                    ? kempty
                                    : Text(
                                        message.username ?? '',
                                        style: textThinStyle1.copyWith(
                                            fontSize: 8.sp, color: kblack),
                                      ),
                                showCol
                                    ? Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: data,
                                      )
                                    : Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        mainAxisSize: MainAxisSize.min,
                                        children: data,
                                      )
                              ],
                            )),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
