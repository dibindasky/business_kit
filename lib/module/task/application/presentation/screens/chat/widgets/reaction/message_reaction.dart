import 'package:bizkit/utils/constants/emoji/emojies.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/domain/model/chat/message.dart';
import 'package:bizkit/module/task/domain/model/chat/reactions_message.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:go_router/go_router.dart';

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
  final Map<String, List<String>> allReactions = emojis;

  void _showAllReactions() {
    showModalBottomSheet(
      showDragHandle: true,
      context: context,
      isScrollControlled: true,
      constraints: BoxConstraints(maxHeight: khieght * 0.6),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DefaultTabController(
          length: allReactions.keys.length,
          child: SizedBox(
            child: Column(
              children: [
                TabBar(
                  tabAlignment: TabAlignment.start,
                  dividerColor: kGreyNormal.withOpacity(0.2),
                  dividerHeight: 1,
                  isScrollable: true,
                  tabs: allReactions.keys
                      .map((category) => Tab(
                            child: Text(
                              category,
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                          ))
                      .toList(),
                ),
                Expanded(
                  child: TabBarView(
                    children: allReactions.keys.map((category) {
                      return GridView.builder(
                        padding: const EdgeInsets.all(16),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 8,
                          mainAxisSpacing: 8,
                          crossAxisSpacing: 8,
                        ),
                        itemCount: allReactions[category]!.length,
                        itemBuilder: (context, index) {
                          final emoji = allReactions[category]![index];
                          return InkWell(
                            onTap: () {
                              widget.onReactionSelected(emoji);
                              Get.find<ChatController>().addReaction(
                                emoji: emoji,
                                message: widget.message,
                              );
                              GoRouter.of(context).pop(context);
                            },
                            child: FadeIn(
                              animate: true,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: kGreyNormal.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  emoji,
                                  style: TextStyle(fontSize: 24.sp),
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildReactionDisplay(bool sender) {
    currentReactions = widget.message.reactions ?? [];
    List<String> icons = [];
    if (currentReactions.isEmpty) {
      return const SizedBox.shrink();
    }
    bool showCount = false;
    final int reactionLength = currentReactions.length;
    for (var i in currentReactions) {
      if (!icons.contains(i.emoji)) {
        icons.add(i.emoji ?? '');
      } else {
        showCount = true;
      }
    }
    return Align(
      alignment: widget.sender ? Alignment.centerRight : Alignment.centerLeft,
      child: GestureDetector(
        onTap: () {
          showModalBottomSheet(
            showDragHandle: true,
            context: context,
            builder: (context) => ChatTaskReactionList(
                currentReactions: currentReactions, message: widget.message),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: kBorderRadius360,
            border: Border.all(
                color: (widget.sender ? kneon : kgrey.withOpacity(0.3))),
            color: (widget.sender ? kneon.withOpacity(0.4) : kwhite),
          ),
          padding: EdgeInsets.symmetric(horizontal: 5.h, vertical: 0.h),
          margin:
              EdgeInsets.only(left: sender ? 0 : 10, right: sender ? 10 : 0),
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: List.generate(
              icons.length < 4 ? icons.length + 1 : 4 + 1,
              (index) {
                if (index >= icons.length) {
                  return Text(reactionLength.toString(),
                      style: Theme.of(context).textTheme.displaySmall);
                }
                return Text(icons[index], style: TextStyle(fontSize: 12.sp));
              },
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                  child: FadeInRight(
                    duration: const Duration(milliseconds: 400),
                    animate: true,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ...widget.reactions.map((emoji) {
                            return InkWell(
                              onTap: () {
                                widget.onReactionSelected(emoji);
                                Get.find<ChatController>().addReaction(
                                    emoji: emoji, message: widget.message);
                              },
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                child: Text(emoji,
                                    style: const TextStyle(fontSize: 24)),
                              ),
                            );
                          }).toList(),
                          GestureDetector(
                            onTap: _showAllReactions,
                            child: const Icon(Icons.add),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
          _buildReactionDisplay(widget.sender),
        ],
      ),
    );
  }
}

class ChatTaskReactionList extends StatefulWidget {
  const ChatTaskReactionList(
      {super.key, required this.currentReactions, required this.message});

  final List<Reactions> currentReactions;
  final Message message;

  @override
  State<ChatTaskReactionList> createState() => _ChatTaskReactionListState();
}

class _ChatTaskReactionListState extends State<ChatTaskReactionList> {
  List<Reactions> currentReactions = [];
  @override
  void initState() {
    for (var e in widget.currentReactions) {
      if (e.myReaciton) {
        currentReactions.insert(0, e);
      } else {
        currentReactions.add(e);
      }
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: currentReactions.length,
      itemBuilder: (context, index) {
        final reaction = currentReactions[index];
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) =>
              ScaleTransition(scale: animation, child: child),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
                color: kgrey.withOpacity(0.06), borderRadius: kBorderRadius10),
            child: ListTile(
              onTap: () {
                final controller = Get.find<ChatController>();
                if (reaction.myReaciton) {
                  setState(() {
                    currentReactions.removeAt(index);
                    GoRouter.of(context).pop(context);
                  });
                  controller.removeReaction(message: widget.message);
                }
              },
              leading: SizedBox(
                height: 30.h,
                width: 30.h,
                child: NetworkImageWithLoader(
                  reaction.profilePicture ?? '',
                  radius: 100,
                  errorWidget: const Icon(Icons.person),
                ),
              ),
              title: Text(reaction.name ?? '',
                  style: Theme.of(context).textTheme.titleSmall),
              subtitle: reaction.myReaciton
                  ? Text(
                      'Tap to remove',
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(color: kgrey),
                    )
                  : null,
              trailing:
                  Text(reaction.emoji ?? '', style: TextStyle(fontSize: 14.sp)),
            ),
          ),
        );
      },
    );
  }
}








// import 'package:animate_do/animate_do.dart';
// import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
// import 'package:bizkit/module/task/domain/model/chat/message.dart';
// import 'package:bizkit/module/task/domain/model/chat/reactions_message.dart';
// import 'package:bizkit/utils/constants/colors.dart';
// import 'package:bizkit/utils/constants/constant.dart';
// import 'package:bizkit/utils/images/network_image_with_loader.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';

// class MessageWithReactions extends StatefulWidget {
//   final Widget child;
//   final Function(String) onReactionSelected;
//   final List<String> reactions;
//   final bool useLongPress;
//   final bool sender;
//   final bool showReactionButton;
//   final Message message;

//   const MessageWithReactions({
//     Key? key,
//     required this.child,
//     required this.onReactionSelected,
//     this.reactions = const ['❤️', '👍', '😂', '😮', '😢', '🙏'],
//     this.useLongPress = true,
//     required this.message,
//     this.showReactionButton = false,
//     required this.sender,
//   }) : super(key: key);

//   @override
//   _MessageWithReactionsState createState() => _MessageWithReactionsState();
// }

// class _MessageWithReactionsState extends State<MessageWithReactions> {
//   List<Reactions> currentReactions = [];

//   Widget _buildReactionDisplay(bool sender) {
//     currentReactions = widget.message.reactions ?? [];
//     List<String> icons = [];
//     if (currentReactions.isEmpty) {
//       return const SizedBox.shrink();
//     }
//     bool showCount = false;
//     final int reactionLength = currentReactions.length;
//     for (var i in currentReactions) {
//       if (!icons.contains(i.emoji)) {
//         icons.add(i.emoji ?? '');
//       } else {
//         showCount = true;
//       }
//     }
//     return Align(
//       alignment: widget.sender ? Alignment.centerRight : Alignment.centerLeft,
//       child: GestureDetector(
//         behavior: HitTestBehavior.translucent,
//         onTap: () {
//           showModalBottomSheet(
//             context: context,
//             enableDrag: true,
//             isDismissible: true,
//             showDragHandle: true,
//             builder: (context) => ChatTaskReactionList(
//                 currentReactions: currentReactions, message: widget.message),
//           );
//         },
//         child: Container(
//           decoration: BoxDecoration(
//             borderRadius: kBorderRadius360,
//             border: Border.all(
//               color: (widget.sender ? kneon : kgrey.withOpacity(0.3)),
//             ),
//             color: (widget.sender ? kneon.withOpacity(0.4) : kwhite),
//           ),
//           padding: EdgeInsets.symmetric(horizontal: 5.h, vertical: 0.h),
//           margin:
//               EdgeInsets.only(left: sender ? 0 : 10, right: sender ? 10 : 0),
//           child: Wrap(
//             crossAxisAlignment: WrapCrossAlignment.center,
//             spacing: 0,
//             children: List.generate(
//               icons.length == 1
//                   ? (1 + ((reactionLength > 1) ? 1 : 0))
//                   : ((icons.length < 4) ? icons.length : 4) + 1,
//               (index) {
//                 if (index >= icons.length) {
//                   return Text(
//                     reactionLength.toString(),
//                     style: Theme.of(context).textTheme.displaySmall,
//                   );
//                 }
//                 final reaction = icons[index];
//                 return Container(
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Text(
//                     reaction,
//                     style: TextStyle(fontSize: 12.sp),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final chatController = Get.find<ChatController>();
//     return SizedBox(
//       width: double.infinity,
//       child: Column(
//         crossAxisAlignment:
//             widget.sender ? CrossAxisAlignment.end : CrossAxisAlignment.start,
//         children: [
//           Column(
//             crossAxisAlignment: widget.sender
//                 ? CrossAxisAlignment.end
//                 : CrossAxisAlignment.start,
//             children: [
//               widget.child,
//               if (widget.showReactionButton)
//                 Material(
//                   elevation: 8,
//                   borderRadius: BorderRadius.circular(25),
//                   child: FadeInRight(
//                     duration: const Duration(milliseconds: 400),
//                     animate: true,
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 8, vertical: 4),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(25),
//                       ),
//                       child: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           ...widget.reactions.map((emoji) {
//                             return InkWell(
//                               onTap: () {
//                                 widget.onReactionSelected(emoji);
//                                 // _removeOverlay();
//                                 chatController.addReaction(
//                                     emoji: emoji, message: widget.message);
//                               },
//                               child: Padding(
//                                 padding:
//                                     const EdgeInsets.symmetric(horizontal: 4),
//                                 child: Text(
//                                   emoji,
//                                   style: const TextStyle(fontSize: 24),
//                                 ),
//                               ),
//                             );
//                           }).toList(),
//                           // add more icons
//                           GestureDetector(
//                               onTap: () {}, child: const Icon(Icons.add))
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//             ],
//           ),
//           // if (!widget.showReactionButton && (currentReactions.isNotEmpty))
//           _buildReactionDisplay(widget.sender),
//         ],
//       ),
//     );
//   }
// }

// class ChatTaskReactionList extends StatefulWidget {
//   const ChatTaskReactionList(
//       {super.key, required this.currentReactions, required this.message});

//   final List<Reactions> currentReactions;
//   final Message message;

//   @override
//   State<ChatTaskReactionList> createState() => _ChatTaskReactionListState();
// }

// class _ChatTaskReactionListState extends State<ChatTaskReactionList> {
//   List<Reactions> currentReactions = [];
//   @override
//   void initState() {
//     for (var e in widget.currentReactions) {
//       if (e.myReaciton) {
//         currentReactions.insert(0, e);
//       } else {
//         currentReactions.add(e);
//       }
//     }
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       itemCount: currentReactions.length,
//       itemBuilder: (context, index) {
//         final reaction = currentReactions[index];
//         return AnimatedSwitcher(
//           duration: const Duration(milliseconds: 300),
//           transitionBuilder: (child, animation) =>
//               ScaleTransition(scale: animation, child: child),
//           child: Container(
//             margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
//             decoration: BoxDecoration(
//                 color: kgrey.withOpacity(0.08), borderRadius: kBorderRadius10),
//             child: ListTile(
//               onTap: () {
//                 final controller = Get.find<ChatController>();
//                 if (reaction.myReaciton) {
//                   setState(() {
//                     currentReactions.removeAt(index);
//                   });
//                   controller.removeReaction(message: widget.message);
//                 }
//               },
//               leading: SizedBox(
//                 height: 30.h,
//                 width: 30.h,
//                 child: NetworkImageWithLoader(
//                   reaction.profilePicture ?? '',
//                   radius: 100,
//                   errorWidget: const Icon(Icons.person),
//                 ),
//               ),
//               title: Text(reaction.name ?? '',
//                   style: Theme.of(context).textTheme.titleSmall),
//               subtitle: reaction.myReaciton
//                   ? Text(
//                       'Tap to remove',
//                       style: Theme.of(context)
//                           .textTheme
//                           .titleSmall
//                           ?.copyWith(color: kgrey),
//                     )
//                   : null,
//               trailing:
//                   Text(reaction.emoji ?? '', style: TextStyle(fontSize: 14.sp)),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }