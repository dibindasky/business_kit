import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/domain/model/chat/message.dart';
import 'package:bizkit/module/task/domain/model/chat/reactions_message.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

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

  Widget _buildReactionDisplay(bool sender) {
    currentReactions = widget.message.reactions ?? [];
    if (currentReactions.isEmpty) {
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
                Material(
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
                ),
            ],
          ),
          // if (!widget.showReactionButton && (currentReactions.isNotEmpty))
            _buildReactionDisplay(widget.sender),
        ],
      ),
    );
  }
}
