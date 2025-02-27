import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/reaction/message_reaction.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/message_read_marker.dart';
import 'package:bizkit/module/task/domain/model/chat/message.dart';
import 'package:bizkit/module/task/domain/model/chat/poll/poll.dart';
import 'package:bizkit/module/task/domain/model/chat/poll/poll_answer.dart';
import 'package:bizkit/module/task/domain/model/chat/poll/vote_poll.dart';
import 'package:bizkit/utils/animations/custom_linear_progress_bar.dart';
import 'package:bizkit/utils/clipper/chat_clipper.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class PollContainerChat extends StatefulWidget {
  const PollContainerChat(
      {super.key, required this.message, required this.active});

  final Message message;
  final bool active;

  @override
  _PollContainerChatState createState() => _PollContainerChatState();
}

class _PollContainerChatState extends State<PollContainerChat> {
  late Poll message;
  List<String> selectedOption = [];
  String lastTapId = '';
  int totalVotes = 0;
  bool showTextField = false;
  bool completed = false;
  bool sender = false;
  int? time;
  bool expired = false;
  final TextEditingController reasonController = TextEditingController();
  final controller = Get.find<ChatController>();

  @override
  void initState() {
    initilize();
    super.initState();
  }

  void markAnswer([String? reason]) {
    Map<String, String> reasons = {};
    for (var e in selectedOption) {
      reasons[e] = reason ?? '';
    }
    // message=widget.message.copyWith(pollAnswers:(widget.message.pollAnswers??[]) );
    controller.addVoteforPol(
      votePoll: VotePoll(
        answerIds: selectedOption,
        pollId: message.pollId,
        reasons: reasons,
      ),
    );
  }

  timerCheck() async {
    await Future.delayed(Duration(seconds: time ?? 0));
    setState(() {
      time = -1;
      expired = true;
    });
  }

  initilize() {
    message = widget.message.poll!;
    sender = message.sender;
    selectedOption.clear();
    totalVotes = 0;
    if (message.pollAnswers != null) {
      for (var x in message.pollAnswers!) {
        if (x.supporters != null) {
          for (var y in x.supporters!) {
            if (y.userId == message.currentUid) {
              completed = true;
              selectedOption.add(x.answerId ?? '');
            }
          }
        }
        totalVotes += x.answerVotes ?? 0;
      }
    }
    time = DateTimeFormater.countdownInSeconds(message.activeUntil ?? '');
    if (!widget.active) {
      expired = true;
    } else if (message.activeUntil == '' || message.activeUntil == 'Always') {
      expired = false;
    } else if (time != null && time! > 0) {
      timerCheck();
    } else {
      expired = true;
    }
  }

  void markUnMarkAnswer(PollAnswer? answer) {
    if (!expired) {
      setState(() {
        if (selectedOption.contains(answer?.answerId ?? '')) {
          selectedOption.remove(answer?.answerId ?? '');
          markAnswer();
          return;
        }
        if (message.multipleAnswer ?? false) {
          if (selectedOption.contains(answer?.answerId ?? '')) {
            selectedOption.remove(answer?.answerId ?? '');
          } else {
            selectedOption.add(answer?.answerId ?? '');
          }
        } else {
          if (selectedOption.contains(answer?.answerId ?? '')) {
            selectedOption = [];
          } else {
            selectedOption = [answer?.answerId ?? ''];
          }
        }
        if (message.multipleAnswer ?? false) {
          showTextField = false;
          markAnswer();
        } else if ((message.resonRequired ?? false) &&
            (selectedOption.contains(answer?.answerId ?? ''))) {
          lastTapId = answer?.answerId ?? '';
          showTextField = true;
        } else {
          showTextField = false;
          markAnswer();
        }
      });
    }
  }

  @override
  void didUpdateWidget(covariant PollContainerChat oldWidget) {
    if (oldWidget.message != widget.message) {
      initilize();
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatController>(
      id: message.localId ?? "",
      builder: (controller) {
        final selected = controller.selectedMessages
                .indexWhere((t) => t.localId == message.localId) !=
            -1;
        return GestureDetector(
          onLongPress: () {
            controller.selectOrUnselectMessage(message: widget.message);
          },
          onTap: () {
            if (controller.selectedMessages.isNotEmpty) {
              controller.selectOrUnselectMessage(message: widget.message);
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
                    message: widget.message,
                    sender: message.sender,
                    showReactionButton:
                        selected && (controller.selectedMessages.length == 1),
                    onReactionSelected: (value) {},
                    child: ClipPath(
                      clipper: ChatBubbleClipper(isSender: sender),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: EdgeInsets.only(
                            left: !sender ? 15.w : 5.w,
                            right: sender ? 15.w : 5.w,
                            top: sender ? 5.w : 0.w,
                            bottom: 2.h),
                        decoration: BoxDecoration(
                          color: sender ? kneonShade2 : kwhite,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (!sender) adjustHieght(2.h),
                            sender
                                ? kempty
                                : Text(
                                    message.userName ?? '',
                                    style: textThinStyle1.copyWith(
                                        fontSize: 8.sp, color: kblack),
                                  ),
                            if (!sender) adjustHieght(4.h),
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10.w, vertical: 5.w),
                              decoration: BoxDecoration(
                                  color: !sender
                                      ? kGreyNormal.withOpacity(0.1)
                                      : kwhite.withOpacity(0.3),
                                  borderRadius: kBorderRadius5),
                              child: Text(message.pollQuestion ?? '',
                                  style: textStyle1.copyWith(
                                      color: sender ? kwhite : kblack)),
                            ),
                            adjustHieght(2.h),
                            ListView(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              children: List.generate(
                                message.pollAnswers?.length ?? 0,
                                (index) {
                                  final answer = message.pollAnswers?[index];
                                  final selected = selectedOption
                                      .contains(answer?.answerId ?? '');
                                  return Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: GestureDetector(
                                          behavior: HitTestBehavior.translucent,
                                          onTap: () {
                                            if (!selected) {
                                              markUnMarkAnswer(answer);
                                            }
                                          },
                                          child: Container(
                                            padding: EdgeInsets.zero,
                                            margin: EdgeInsets.symmetric(
                                                vertical: 5.h),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                // Checkbox
                                                Container(
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: sender
                                                            ? kwhite
                                                            : kblack,
                                                        width: 2.0),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            500.0),
                                                  ),
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color: selectedOption
                                                              .contains(answer
                                                                      ?.answerId ??
                                                                  '')
                                                          ? sender
                                                              ? kwhite
                                                              : kblack
                                                          : Colors.transparent,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              50),
                                                    ),
                                                    padding: EdgeInsets.all(
                                                        selected ? 0 : 8.0),
                                                    child: selected
                                                        ? Icon(
                                                            Icons.check,
                                                            color: sender
                                                                ? kblack
                                                                : kwhite,
                                                            size: 15,
                                                          )
                                                        : null,
                                                  ),
                                                ),
                                                kWidth10,
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Text(
                                                        answer?.answerText ??
                                                            '',
                                                        style: textThinStyle1
                                                            .copyWith(
                                                                color: sender
                                                                    ? kwhite
                                                                    : kblack),
                                                      ),
                                                      CustomLinearProgressBar(
                                                        height: 5.h,
                                                        progress: answer?.answerVotes ==
                                                                    null ||
                                                                totalVotes == 0
                                                            ? 0
                                                            : ((answer!.answerVotes!) /
                                                                    totalVotes)
                                                                .toDouble(),
                                                        progressColor: sender
                                                            ? kwhite
                                                            : kneonShade,
                                                        backgroundColor: kgrey
                                                            .withOpacity(0.15),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                adjustWidth(10.w)
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      sender || completed
                                          ? SizedBox(
                                              width: 20.h,
                                              child: FittedBox(
                                                fit: BoxFit.scaleDown,
                                                child: Text(
                                                  "${answer?.answerVotes ?? 0}",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .displaySmall
                                                      ?.copyWith(
                                                          color: sender
                                                              ? kwhite
                                                              : kblack),
                                                ),
                                              ),
                                            )
                                          : kempty
                                    ],
                                  );
                                },
                              ),
                            ),
                            if (expired || (!showTextField))
                              Align(
                                child: GestureDetector(
                                  onTap: () {
                                    if (!selected) {
                                      controller.pollDetail.value = message;
                                      GoRouter.of(context).pushNamed(
                                        Routes.taskChatPollDetail,
                                      );
                                    }
                                  },
                                  child: Text(
                                    'SEE VOTES',
                                    style: textThinStyle1.copyWith(
                                      color: sender ? kwhite : kblack,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ),
                              )
                            else if (!showTextField && !completed)
                              kempty
                            else
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 5.h, vertical: 5.h),
                                decoration: BoxDecoration(
                                    color: kwhite,
                                    borderRadius: kBorderRadius10),
                                child: TextField(
                                  maxLines: 3,
                                  maxLength: 250,
                                  controller: reasonController,
                                  style:
                                      TextStyle(color: kblack, fontSize: 12.sp),
                                  decoration: InputDecoration(
                                    hintText: 'Let us know why ?',
                                    hintStyle: Theme.of(context)
                                        .textTheme
                                        .displaySmall,
                                    contentPadding:
                                        const EdgeInsets.only(left: 10),
                                    border: InputBorder.none,
                                    suffix: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          markAnswer(reasonController.text);
                                          completed = true;
                                          showTextField = false;
                                        });
                                        reasonController.clear();
                                      },
                                      child: Padding(
                                        padding: EdgeInsets.all(5.w),
                                        child: ClipRRect(
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(100)),
                                          child: ColoredBox(
                                            color: kblack,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Icon(Icons.send,
                                                  color: kwhite, size: 18.w),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            adjustHieght(2.h),
                            Row(
                              children: [
                                Text(
                                  '$totalVotes votes • ${expired ? 'Expired' : 'Active'}',
                                  style: textThinStyle1.copyWith(
                                      fontSize: 10.sp,
                                      color: sender ? kwhite : kblack),
                                ),
                                const Spacer(),
                                Text(
                                  DateTimeFormater.formatTimeAMPM(
                                      message.timestamp ?? ''),
                                  style: textThinStyle1.copyWith(
                                      color: sender ? kgrey : kgrey,
                                      fontSize: 8.sp),
                                ),
                                sender ? kWidth10 : kempty,
                                sender
                                    ? MessageReadMarker(
                                        message: widget.message,
                                        read: message.readByAll,
                                        pending:
                                            message.messageId?.isEmpty ?? true)
                                    : kempty
                              ],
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
}
