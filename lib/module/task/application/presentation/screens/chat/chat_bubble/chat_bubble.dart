import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/message_read_marker.dart';
import 'package:bizkit/module/task/domain/model/chat/message.dart';
import 'package:bizkit/module/task/domain/model/chat/reactions_message.dart';
import 'package:bizkit/module/task/domain/model/chat/text/text_message.dart';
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

  const ChatBubble({
    super.key,
    required this.message,
    this.showArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ChatController>();
    final message = this.message.textMessage!;
    final bool showCol = (message.message ?? '').length > 15;
    List<Widget> data = [
      Text(
        message.message ?? '',
        style: textStyle1.copyWith(color: message.sender ? kwhite : kblack),
      ),
      showCol ? kempty : adjustWidth(8.w),
      Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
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
                  read: message.readByAll,
                  pending: (message.messageId?.isEmpty ?? true))
              : kempty
        ],
      ),
    ];
    return Align(
      alignment: message.sender ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.0.w),
        child: Padding(
          padding: EdgeInsets.only(
              top: 5.0.w,
              bottom: 0.w,
              left: message.sender ? 50.w : 0.w,
              right: !message.sender ? 50.w : 0.w),
          child: GestureDetector(
            onLongPress: () {
              controller.selectOrUnselectMessage(message: this.message);
            },
            onTap: () {
              if (controller.selectedMessages.isNotEmpty) {
                controller.selectOrUnselectMessage(message: this.message);
              }
            },
            child: Obx(() {
              final selected = controller.selectedMessages.indexWhere(
                      (t) => t.messageId == this.message.messageId) !=
                  -1;
              return MessageWithReactions(
                message: this.message,
                sender: message.sender,
                showReactionButton:
                    selected && (controller.selectedMessages.length == 1),
                onReactionSelected: (value) {},
                child: ClipPath(
                  clipper: ChatBubbleClipper(
                      isSender: message.sender, showArrow: showArrow),
                  child: Container(
                      color: selected
                          ? kblue
                          : message.sender
                              ? neonShade.withGreen(190)
                              : kwhite,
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
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: data,
                                )
                              : Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisSize: MainAxisSize.min,
                                  children: data,
                                )
                        ],
                      )),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class MessageWithReactions extends StatefulWidget {
  final Widget child;
  final Function(String) onReactionSelected;
  final List<String> reactions;
  final bool useLongPress;
  final bool sender;
  final bool showReactionButton;
  final Message message;

  const MessageWithReactions({
    Key? key,
    required this.child,
    required this.onReactionSelected,
    this.reactions = const ['❤️', '👍', '😂', '😮', '😢', '🙏'],
    this.useLongPress = true,
    required this.message,
    this.showReactionButton = false,
    required this.sender,
  }) : super(key: key);

  @override
  _MessageWithReactionsState createState() => _MessageWithReactionsState();
}

class _MessageWithReactionsState extends State<MessageWithReactions> {
  List<Reactions> currentReactions = [];

  // OverlayEntry? _overlayEntry;
  // final LayerLink _layerLink = LayerLink();

  // void _showReactionMenu(BuildContext context) {
  //   final RenderBox renderBox = context.findRenderObject() as RenderBox;
  //   final Size size = renderBox.size;
  //   final Offset offset = renderBox.localToGlobal(Offset.zero);

  //   _overlayEntry = OverlayEntry(
  //     builder: (context) => Positioned(
  //       top: offset.dy,
  //       left: offset.dx,
  //       child: Material(
  //         elevation: 8,
  //         borderRadius: BorderRadius.circular(25),
  //         child: Container(
  //           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  //           decoration: BoxDecoration(
  //             color: Colors.white,
  //             borderRadius: BorderRadius.circular(25),
  //           ),
  //           child: Row(
  //             mainAxisSize: MainAxisSize.min,
  //             children: widget.reactions.map((emoji) {
  //               return InkWell(
  //                 onTap: () {
  //                   widget.onReactionSelected(emoji);
  //                   _removeOverlay();
  //                 },
  //                 child: Padding(
  //                   padding: const EdgeInsets.symmetric(horizontal: 4),
  //                   child: Text(
  //                     emoji,
  //                     style: const TextStyle(fontSize: 24),
  //                   ),
  //                 ),
  //               );
  //             }).toList(),
  //           ),
  //         ),
  //       ),
  //     ),
  //   );

  //   Overlay.of(context).insert(_overlayEntry!);
  // }

  // void _removeOverlay() {
  //   _overlayEntry?.remove();
  //   _overlayEntry = null;
  // }

  @override
  void initState() {
    currentReactions = widget.message.reactions ?? [];
    print('reaction init  ${widget.message.messageId}==>  $currentReactions');
    super.initState();
  }

  Widget _buildReactionDisplay(bool sender) {
    if (currentReactions == null || currentReactions.isEmpty) {
      return const SizedBox.shrink();
    }
    final int reactionLength = currentReactions.length;

    return Align(
      alignment: widget.sender ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: kBorderRadius360,
          border: Border.all(
            color: (widget.sender
                ? neonShade.withGreen(190)
                : kgrey.withOpacity(0.3)),
          ),
          color: (widget.sender
              ? neonShade.withGreen(190).withOpacity(0.3)
              : kwhite),
        ),
        padding: EdgeInsets.symmetric(horizontal: 5.h, vertical: 1.h),
        margin: EdgeInsets.only(left: sender ? 0 : 10, right: sender ? 10 : 0),
        child: Wrap(
          spacing: 0,
          children: List.generate(
            reactionLength == 1
                ? 1
                : ((reactionLength < 4) ? reactionLength : 4) + 1,
            (index) {
              if (index >= reactionLength) {
                return Text(
                  reactionLength.toString(),
                  style: Theme.of(context).textTheme.displaySmall,
                );
              }
              final reaction = currentReactions[index];
              return InkWell(
                onTap: () => widget.onReactionSelected(reaction.emoji ?? ''),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    reaction.emoji ?? '',
                    style: TextStyle(fontSize: 12.sp),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final chatController = Get.find<ChatController>();
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment:
            widget.sender ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: widget.sender
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.start,
            children: [
              widget.child,
              if (widget.showReactionButton)
                Positioned(
                    child: Material(
                  elevation: 8,
                  borderRadius: BorderRadius.circular(25),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: widget.reactions.map((emoji) {
                        return InkWell(
                          onTap: () {
                            widget.onReactionSelected(emoji);
                            // _removeOverlay();
                            chatController.addReaction(
                                emoji: emoji, message: widget.message);
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Text(
                              emoji,
                              style: const TextStyle(fontSize: 24),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                )),
            ],
          ),
          if (!widget.showReactionButton && (currentReactions.isNotEmpty))
            _buildReactionDisplay(widget.sender),
        ],
      ),
    );
    // return Column(
    //   crossAxisAlignment:
    //       widget.sender ? CrossAxisAlignment.start : CrossAxisAlignment.end,
    //   children: [
    //     Stack(
    //       children: [
    //         GestureDetector(
    //           onLongPress:
    //               widget.useLongPress ? () => _showReactionMenu(context) : null,
    //           onTapDown: (_) => _removeOverlay(),
    //           child: widget.child,
    //         ),
    //         if (widget.showReactionButton)
    //           Positioned(
    //             right: 0,
    //             top: 0,
    //             child: GestureDetector(
    //               onTap: () => _showReactionMenu(context),
    //               child: Container(
    //                 padding: EdgeInsets.all(4),
    //                 decoration: BoxDecoration(
    //                   color: Colors.white,
    //                   shape: BoxShape.circle,
    //                   boxShadow: [
    //                     BoxShadow(
    //                       color: Colors.black.withOpacity(0.1),
    //                       spreadRadius: 1,
    //                       blurRadius: 2,
    //                     ),
    //                   ],
    //                 ),
    //                 child: Icon(
    //                   Icons.emoji_emotions_outlined,
    //                   size: 16,
    //                   color: Colors.grey[600],
    //                 ),
    //               ),
    //             ),
    //           ),
    //       ],
    //     ),
    //     if (widget.currentReactions?.isNotEmpty ?? false)
    //       _buildReactionDisplay(),
    //   ],
    // );
  }

  @override
  void dispose() {
    // _removeOverlay();
    super.dispose();
  }
}
