import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/reaction/message_reaction.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/message_read_marker.dart';
import 'package:bizkit/module/task/domain/model/chat/message.dart';
import 'package:bizkit/module/task/domain/model/chat/voice/voice_model.dart';
import 'package:bizkit/packages/sound/just_audio.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class VoiceMessageCard extends StatefulWidget {
  const VoiceMessageCard({
    super.key,
    required this.message,
  });

  final Message message;

  @override
  State<VoiceMessageCard> createState() => _VoiceMessageCardState();
}

class _VoiceMessageCardState extends State<VoiceMessageCard> {
  AudioPlayerHandler audioPlayerHandler = AudioPlayerHandler();
  bool isPlaying = false;
  double sliderValue = 0.0;
  double totalDuration = 1.0;
  late VoiceMessage message;

  @override
  void initState() {
    message = widget.message.voiceMessage!;
    totalDuration = Duration(
            seconds: DateTimeFormater.convertMMSSToTotalSeconds(
                message.duration ?? '00:01'))
        .inMilliseconds
        .toDouble();
    super.initState();
  }

  @override
  void dispose() {
    audioPlayerHandler.dispose();
    super.dispose();
  }

  void togglePlayPause() {
    totalDuration = Duration(
            seconds: DateTimeFormater.convertMMSSToTotalSeconds(
                message.duration ?? '00:01'))
        .inMilliseconds
        .toDouble();
    if (isPlaying) {
      setState(() {
        isPlaying = false;
      });
      audioPlayerHandler.pauseAudio();
    } else if (sliderValue == totalDuration) {
      setState(() {
        sliderValue = 0.0;
        isPlaying = true;
      });
      playAudio();
    } else if (sliderValue != 0.0) {
      setState(() {
        isPlaying = true;
      });
      audioPlayerHandler.resumeAudio();
    } else {
      playAudio();
    }
  }

  playAudio() {
    setState(() {
      isPlaying = true;
    });
    audioPlayerHandler.playAudioFromBase64(
      message.voice ?? '',
      onCurrentPositionChanged: (currentPosition) {
        totalDuration = Duration(
                seconds: DateTimeFormater.convertMMSSToTotalSeconds(
                    message.duration ?? '00:01'))
            .inMilliseconds
            .toDouble();
        setState(() {
          // isPlaying = true;
          sliderValue = currentPosition.inMilliseconds.toDouble();
          if (sliderValue > totalDuration) totalDuration = sliderValue;
        });
      },
      whenFinished: () {
        setState(() {
          isPlaying = false;
          totalDuration = Duration(
                  seconds: DateTimeFormater.convertMMSSToTotalSeconds(
                      message.duration ?? '00:01'))
              .inMilliseconds
              .toDouble();
          sliderValue = 0.0;
          audioPlayerHandler.stopAudio();
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final sender = message.sender;
    return GetBuilder<ChatController>(
      id: message.localId ?? "",
      builder: (controller) {
        final selected = controller.selectedMessages
                .indexWhere((t) => t.localId == widget.message.localId) !=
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
                    bottom: 2.w,
                    left: sender ? 50.w : 10.w,
                    right: !sender ? 50.w : 10.w,
                  ),
                  child: MessageWithReactions(
                    message: widget.message,
                    sender: message.sender,
                    showReactionButton:
                        selected && (controller.selectedMessages.length == 1),
                    onReactionSelected: (value) {},
                    child: AnimatedContainer(
                      padding: EdgeInsets.only(
                          left: 5.w, right: 5.w, top: 5.h, bottom: 0.h),
                      decoration: BoxDecoration(
                        borderRadius: kBorderRadius5,
                        color: sender ? kneonShade2 : kwhite,
                      ),
                      duration: const Duration(milliseconds: 300),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          sender
                              ? kempty
                              : Text(
                                  message.username ?? '',
                                  style: textThinStyle1.copyWith(
                                      fontSize: 8.sp,
                                      color: kblack.withOpacity(0.7)),
                                ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  if (!selected) {
                                    togglePlayPause();
                                  }
                                },
                                child: Icon(
                                  isPlaying ? Icons.pause : Icons.play_arrow,
                                  color: sender ? kwhite : kblack,
                                ),
                              ),
                              Expanded(
                                child: SliderTheme(
                                  data: SliderTheme.of(context).copyWith(
                                    trackHeight: 2.h,
                                    thumbShape: RoundSliderThumbShape(
                                        enabledThumbRadius: 6.h),
                                    activeTrackColor: sender ? kwhite : kblack,
                                    inactiveTrackColor: Colors.grey,
                                    thumbColor: kwhite,
                                    overlayColor: kwhite,
                                    overlayShape: const RoundSliderOverlayShape(
                                      overlayRadius: 20.0,
                                    ),
                                  ),
                                  child: Slider(
                                    min: 0.0,
                                    max: totalDuration,
                                    value: sliderValue,
                                    onChanged: (value) {
                                      setState(() {
                                        sliderValue = value;
                                      });
                                      audioPlayerHandler.audioPlayer.seek(
                                        Duration(milliseconds: value.toInt()),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  message.duration ?? "",
                                  style: textThinStyle1.copyWith(
                                      color: sender ? kgrey : kgrey,
                                      fontSize: 8.sp),
                                ),
                                kWidth10,
                                Text(
                                  DateTimeFormater.formatTimeAMPM(
                                      message.timestamp),
                                  style: textThinStyle1.copyWith(
                                      color: sender ? kgrey : kgrey,
                                      fontSize: 8.sp),
                                ),
                                sender ? kWidth10 : kempty,
                                sender
                                    ? MessageReadMarker(
                                        message: widget.message,
                                        read: message.readByAll ?? false,
                                        pending:
                                            message.messageId?.isEmpty ?? true)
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
        );
      },
    );
  }
}
