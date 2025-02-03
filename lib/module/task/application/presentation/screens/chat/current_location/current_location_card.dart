import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/reaction/message_reaction.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/message_read_marker.dart';
import 'package:bizkit/module/task/domain/model/chat/current_location/current_location_message.dart';
import 'package:bizkit/module/task/domain/model/chat/message.dart';
import 'package:bizkit/utils/clipper/chat_pol_clipper.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CurrentLocationCard extends StatelessWidget {
  const CurrentLocationCard({super.key, required this.message});

  final Message message;

  @override
  Widget build(BuildContext context) {
    final message = this.message.currentLocation!;
    final sender = message.sender;
    return GetBuilder<ChatController>(
        id: message.localId ?? "",
        builder: (controller) {
          bool selected = controller.selectedMessages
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
                        bottom: 2.w,
                        left: sender ? 50.w : 0.w,
                        right: !sender ? 50.w : 0.w),
                    child: MessageWithReactions(
                      message: this.message,
                      sender: message.sender,
                      showReactionButton:
                          selected && (controller.selectedMessages.length == 1),
                      onReactionSelected: (value) {},
                      child: ClipPath(
                        clipper: PollChatClipper(isSender: sender),
                        child: AnimatedContainer(
                          padding: EdgeInsets.only(
                              left: !sender ? 15.w : 5.w,
                              right: sender ? 15.w : 5.w,
                              top: 5.h,
                              bottom: 4.h),
                          decoration: BoxDecoration(
                            color: sender ? kneonShade2 : kwhite,
                          ),
                          duration: const Duration(milliseconds: 300),
                          child: Column(
                            crossAxisAlignment: sender
                                ? CrossAxisAlignment.end
                                : CrossAxisAlignment.start,
                            children: [
                              sender
                                  ? kempty
                                  : Text(
                                      message.username ?? '',
                                      style: textThinStyle1.copyWith(
                                          fontSize: 8.sp,
                                          color:
                                              sender ? Colors.white : kblack),
                                    ),
                              Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      if (!selected) {
                                        controller.launchMapCurrentLocation(
                                            context,
                                            message.location ?? [0.0, 0.0]);
                                      }
                                    },
                                    child: const Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Center(
                                        child: CircleAvatar(
                                          // radius: 25.h,
                                          backgroundImage:
                                              AssetImage(mapMarker),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 3.h, horizontal: 3.h),
                                      decoration: BoxDecoration(
                                          borderRadius: kBorderRadius5,
                                          color: sender
                                              ? kwhite.withOpacity(0.2)
                                              : kgrey.withOpacity(0.1)),
                                      child: Text(
                                        message.place ?? '',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(
                                                color:
                                                    sender ? kwhite : kblack),
                                      ),
                                    ),
                                  ),
                                  adjustWidth(5)
                                ],
                              ),
                              GestureDetector(
                                onTap: () {
                                  if (!selected) {
                                    controller.launchMapCurrentLocation(context,
                                        message.location ?? [0.0, 0.0]);
                                  }
                                },
                                child: Container(
                                  // width: double.infinity,
                                  margin: EdgeInsets.symmetric(
                                      vertical: 3.h, horizontal: 3.h),
                                  padding: EdgeInsets.symmetric(
                                      vertical: 5.h, horizontal: 3.h),
                                  decoration: BoxDecoration(
                                      borderRadius: kBorderRadius5,
                                      color: sender
                                          ? kwhite.withOpacity(0.2)
                                          : kgrey.withOpacity(0.1)),
                                  child: Center(
                                      child: Text(
                                    'View Map',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(
                                            color: sender ? kwhite : kblack,
                                            fontSize: 13),
                                  )),
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    DateTimeFormater.formatTimeAMPM(
                                        message.timestamp ?? ''),
                                    style: textThinStyle1.copyWith(
                                        color: kgrey, fontSize: 8.sp),
                                  ),
                                  sender ? kWidth10 : kempty,
                                  sender
                                      ? MessageReadMarker(
                                          message: this.message,
                                          read: message.readByAll ?? false,
                                          pending: message.messageId?.isEmpty ??
                                              true,
                                        )
                                      : kempty
                                ],
                              )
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
        });
  }
}
