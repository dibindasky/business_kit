import 'dart:developer';

import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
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

class SubTaskCompletionInfoCard extends StatelessWidget {
  const SubTaskCompletionInfoCard({super.key, required this.message});

  final Message message;

  @override
  Widget build(BuildContext context) {
    final message = this.message.subtaskCompletionInfo!;
    final sender = message.sender;
    String? formattedDuration = _formatDuration(message.updateData?.duration);
    return GetBuilder<ChatController>(
      id: message.localId ?? "",
      builder: (controller) {
        final selected = controller.selectedMessages
                .indexWhere((t) => t.localId == this.message.localId) !=
            -1;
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
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.0.w),
                child: Padding(
                  padding: EdgeInsets.only(
                      top: 5.0.w,
                      bottom: 0.w,
                      left: sender ? 50.w : 0.w,
                      right: !sender ? 50.w : 0.w),
                  child: MessageWithReactions(
                    message: this.message,
                    sender: message.sender,
                    showReactionButton:
                        selected && (controller.selectedMessages.length == 1),
                    onReactionSelected: (value) {},
                    child: ClipPath(
                      clipper: ChatBubbleClipper(isSender: sender),
                      child: Container(
                        padding: EdgeInsets.only(
                            bottom: 5.w,
                            top: sender ? 5.w : 0.w,
                            left: sender ? 5.w : 15.w,
                            right: sender ? 15.w : 5.w),
                        decoration: BoxDecoration(
                          color: sender ? kneonShade2 : kwhite,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (!sender) adjustHieght(2.h),
                            sender
                                ? kempty
                                : Text(
                                    message.username ?? '',
                                    style: textThinStyle1.copyWith(
                                        fontSize: 8.sp,
                                        color: sender
                                            ? kwhite.withOpacity(0.7)
                                            : kblack),
                                  ),
                            if (!sender) adjustHieght(4.h),
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.only(
                                  left: 5.w, top: 5.w, bottom: 2.w, right: 5.w),
                              decoration: BoxDecoration(
                                  borderRadius: kBorderRadius5,
                                  color: sender
                                      ? kwhite.withOpacity(0.3)
                                      : kgrey.withOpacity(0.1)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Sub Task Completion Info",
                                    style: textThinStyle1.copyWith(
                                      color: sender ? Colors.white : kblack,
                                      fontSize: 10.sp,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                  Text(
                                    message.title ?? '',
                                    style: textThinStyle1.copyWith(
                                        fontSize: 12.sp,
                                        color: sender ? Colors.white : kblack),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 5.w),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        "Duration : ",
                                        style: textThinStyle1.copyWith(
                                            fontSize: 10.sp,
                                            fontWeight: FontWeight.bold,
                                            color:
                                                sender ? Colors.white : kblack),
                                      ),
                                      Expanded(
                                        child: Text(
                                          formattedDuration ?? '',
                                          style: textThinStyle1.copyWith(
                                              fontSize: 10.sp,
                                              color: sender
                                                  ? Colors.white
                                                  : kblack),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    "Description :",
                                    style: textThinStyle1.copyWith(
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.bold,
                                        color: sender ? Colors.white : kblack),
                                  ),
                                  Text(
                                    message.description ?? '',
                                    style: textThinStyle1.copyWith(
                                        fontSize: 10.sp,
                                        color: sender ? Colors.white : kblack),
                                  ),
                                ],
                              ),
                            ),
                            // kHeight5,
                            Align(
                              alignment: Alignment.bottomRight,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    DateTimeFormater.formatTimeAMPM(
                                        message.timestamp),
                                    style: textThinStyle1.copyWith(
                                        color: kgrey, fontSize: 8.sp),
                                  ),
                                  sender ? kWidth10 : kempty,
                                  sender
                                      ? MessageReadMarker(
                                          message: this.message,
                                          read: message.readByAll,
                                          pending: message.messageId?.isEmpty ??
                                              true,
                                        )
                                      : kempty
                                ],
                              ),
                            ),
                          ],
                        ),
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

  String? _formatDuration(String? duration) {
    if (duration == null || duration.isEmpty) return null;

    try {
      List<String> parts = duration.split(':');
      if (parts.length < 3) return duration;

      final int hours = int.parse(parts[0]);
      final int minutes = int.parse(parts[1]);
      final List<String> secondsAndMillis = parts[2].split('.');
      final int seconds = int.parse(secondsAndMillis[0]);

      StringBuffer result = StringBuffer();

      if (hours > 0) result.write('$hours hours ');
      if (minutes > 0 || hours > 0) result.write('$minutes minutes ');
      result.write('$seconds seconds');

      return result.toString().trim();
    } catch (e) {
      log('Error formatting duration: $e');
      return duration;
    }
  }
}
