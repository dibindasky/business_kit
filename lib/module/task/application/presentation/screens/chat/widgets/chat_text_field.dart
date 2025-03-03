import 'dart:async';

import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/preview_widgets/voice_preview_container.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/attachments_chat_dialog.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
// import 'package:social_media_recorder/audio_encoder_type.dart';
// import 'package:social_media_recorder/screen/social_media_recorder.dart';

class ChatTextfieldContainer extends StatefulWidget {
  const ChatTextfieldContainer({
    super.key,
  });

  @override
  State<ChatTextfieldContainer> createState() => _ChatTextfieldContainerState();
}

class _ChatTextfieldContainerState extends State<ChatTextfieldContainer> {
  int maxLines = 1;
  final int maxAllowedLines = 5;
  bool typing = false;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ChatController>();
    return AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        height: 50.h + maxLines * 10.h,
        width: double.infinity,
        decoration: const BoxDecoration(
          // color: klightDarkGrey,
          border: Border(
            top: BorderSide(color: kGrayLight, width: 1),
          ),
        ),
        child: Obx(() {
          return Row(
            children: [
              if (!controller.isRecording.value)
                IconButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => const AttachmentsChatDialog(),
                    );
                  },
                  icon: const Icon(Icons.add, color: kneon),
                ),
              if (!controller.isRecording.value)
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: ClipRRect(
                      borderRadius: kBorderRadius25,
                      child: TextField(
                        onTap: () {
                          Timer(const Duration(milliseconds: 200), () {
                            if (controller.loadedImages.isEmpty) {
                              controller.chatScrollController.animateTo(
                                controller.chatScrollController.position
                                    .minScrollExtent,
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.ease,
                              );
                            }
                          });
                        },
                        controller: controller.controller,
                        onChanged: (value) {
                          onChanged(value, context);
                        },
                        textInputAction: TextInputAction.newline,
                        maxLines: maxLines == 1 ? null : maxLines,
                        style: textStyle1.copyWith(color: kblack),
                        decoration: InputDecoration(
                          focusColor: knill,
                          focusedBorder: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 10.w, vertical: 0),
                          hintText: 'Send message ...',
                          hintStyle: Theme.of(context).textTheme.displaySmall,
                          filled: true,
                          enabledBorder: InputBorder.none,
                          fillColor: kwhite,
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                ),
              if (controller.isRecording.value)
                const Expanded(child: VoicePreviewChat()),
              Obx(
                () => controller.loadedImages.isNotEmpty ||
                        controller.controller.text != ''
                    ? IconButton(
                        onPressed: () {
                          controller.loadedImages.isNotEmpty
                              // send image if image is selected
                              ? controller.sendImageBase64()
                              // send text message
                              : controller.sendTextMessage();
                          setState(() {
                            maxLines = 1;
                          });
                        },
                        icon: const Icon(
                          Icons.send,
                          color: kneon,
                        ),
                      )
                    : Row(
                        children: [
                          Obx(() => controller.isRecording.value
                              ? kempty
                              : GestureDetector(
                                  onTap: () {
                                    controller.getImageBase64(camera: true);
                                  },
                                  child: const Padding(
                                    padding: EdgeInsets.only(left: 5),
                                    child: CircleAvatar(
                                      radius: 18,
                                      child: Icon(
                                        Icons.camera_alt_outlined,
                                        size: 19,
                                      ),
                                    ),
                                  ),
                                )),
                          Obx(() {
                            return GestureDetector(
                              onTap: controller.micTap,
                              onLongPress: controller.micTap,
                              onLongPressUp: controller.micTap,
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(right: 5, left: 5),
                                child: CircleAvatar(
                                  radius:
                                      controller.isRecording.value ? 30 : 18,
                                  backgroundColor: controller.isRecording.value
                                      ? kred.withOpacity(0.2)
                                      : kneon,
                                  child: Icon(
                                    controller.isRecording.value
                                        ? Icons.stop_circle_outlined
                                        : Icons.mic,
                                    size:
                                        controller.isRecording.value ? 25 : 18,
                                    color: controller.isRecording.value
                                        ? kred
                                        : kblack,
                                  ),
                                ),
                              ),
                            );
                          })
                          // IconButton(
                          //   onPressed: () {

                          //     // Navigator.push(
                          //     //     context,
                          //     //     MaterialPageRoute(
                          //     //       builder: (context) => AudioRecorderScreen(),
                          //     //     ));
                          //   },
                          //   icon: const Icon(Icons.mic, color: neonShade),
                          // ),
                        ],
                      ),
              )
            ],
          );
        }));
  }

  void onChanged(String value, BuildContext context) async {
    // final taskController = Get.find<CreateTaskController>();
    final controller = Get.find<ChatController>();
    controller.checkForMentions(value);
    controller.messageTyping();
    // if (value.isNotEmpty && value[value.length] == '@') {
    //   final RenderBox button = context.findRenderObject() as RenderBox;
    //   // Get the size and position of the button
    //   final Size buttonSize = button.size;
    //   final Offset buttonPosition = button.localToGlobal(Offset.zero);

    //   // Show the menu at the calculated position
    //   final selectedValue = await showMenu(
    //       context: context,
    //       position: RelativeRect.fromLTRB(
    //         buttonPosition.dx, // Left
    //         buttonPosition.dy - 10, // Top (above the button)
    //         buttonPosition.dx + buttonSize.width, // Right
    //         buttonPosition.dy, // Bottom (align with the top of the button)
    //       ),
    //       items: List.generate(
    //           taskController.singleTask.value.assignedToDetails?.length ?? 0,
    //           (index) {
    //         final item =
    //             taskController.singleTask.value.assignedToDetails![index];
    //         return PopupMenuItem(
    //           child: Text(item.name ?? ''),
    //         );
    //       }));
    // }
    if (value == '') {
      setState(() {
        maxLines = 1;
      });
      return;
    }

    // Calculate the height of the text to determine the number of lines
    TextSpan span = TextSpan(
      style: textStyle1.copyWith(color: kblack),
      text: value,
    );

    TextPainter tp = TextPainter(
      text: span,
      textDirection: TextDirection.ltr,
      maxLines: maxAllowedLines, // Set maxLines to the max allowed lines
    );

    tp.layout(maxWidth: MediaQuery.of(context).size.width - ((16 + 24) * 3));

    if (tp.didExceedMaxLines) {
      setState(() {
        maxLines = maxAllowedLines;
      });
    } else {
      setState(() {
        maxLines = tp.computeLineMetrics().length;
      });
    }
  }
}

// class ChatTextfieldContainer extends StatefulWidget {
//   const ChatTextfieldContainer({
//     super.key,
//   });

//   @override
//   State<ChatTextfieldContainer> createState() => _ChatTextfieldContainerState();
// }

// class _ChatTextfieldContainerState extends State<ChatTextfieldContainer> {
//   int maxLines = 1;
//   final int maxAllowedLines = 5;
//   bool typing = false;
//   bool isRecording = false;

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<ChatController>();
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 500),
//       height: 50.h + maxLines * 10.h,
//       width: double.infinity,
//       decoration: const BoxDecoration(
//         border: Border(
//           top: BorderSide(color: kGrayLight, width: 1),
//         ),
//       ),
//       child: Row(
//         children: [
//           if (!isRecording)
//             IconButton(
//               onPressed: () {
//                 showDialog(
//                     context: context,
//                     builder: (context) => const AttachmentsChatDialog());
//               },
//               icon: const Icon(Icons.add, color: neonShade),
//             ),
//           Expanded(
//             child: Padding(
//               padding: EdgeInsets.symmetric(vertical: 10.h),
//               child: ClipRRect(
//                 borderRadius: kBorderRadius25,
//                 child: isRecording
//                     ? _buildRecordingUI()
//                     : TextField(
//                         onTap: () {
//                           Timer(const Duration(milliseconds: 200), () {
//                             if (controller.loadedImages.isEmpty) {
//                               controller.chatScrollController.animateTo(
//                                 controller.chatScrollController.position
//                                     .minScrollExtent,
//                                 duration: const Duration(milliseconds: 300),
//                                 curve: Curves.ease,
//                               );
//                             }
//                           });
//                         },
//                         controller: controller.controller,
//                         onChanged: onChanged,
//                         textInputAction: TextInputAction.newline,
//                         maxLines: maxLines == 1 ? null : maxLines,
//                         style: textStyle1.copyWith(color: kblack),
//                         decoration: InputDecoration(
//                           focusColor: knill,
//                           focusedBorder: InputBorder.none,
//                           contentPadding: EdgeInsets.symmetric(
//                               horizontal: 10.w, vertical: 0),
//                           hintText: 'Send message ...',
//                           hintStyle: Theme.of(context).textTheme.displaySmall,
//                           filled: true,
//                           enabledBorder: InputBorder.none,
//                           fillColor: kwhite,
//                           border: InputBorder.none,
//                         ),
//                       ),
//               ),
//             ),
//           ),
//           Obx(
//             () => controller.loadedImages.isNotEmpty ||
//                     controller.controller.text != ''
//                 ? IconButton(
//                     onPressed: () {
//                       controller.loadedImages.isNotEmpty
//                           ? controller.sendImageBase64()
//                           : controller.sendTextMessage();
//                       setState(() {
//                         maxLines = 1;
//                       });
//                     },
//                     icon: const Icon(Icons.send, color: neonShade),
//                   )
//                 : Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       IconButton(
//                         onPressed: () {
//                           controller.getImageBase64(camera: true);
//                         },
//                         icon: const Icon(Icons.camera_alt_outlined,
//                             color: neonShade),
//                       ),
//                       Container(
//                         margin: EdgeInsets.only(right: 8.w),
//                         child: SocialMediaRecorder(
//                           sendRequestFunction: (soundFile, time) {
//                             // Handle the recorded audio file here
//                             setState(() => isRecording = false);
//                             // Add your audio sending logic here
//                           },
//                           encode: AudioEncoderType.AAC,
//                           recordIcon: const Icon(
//                             Icons.mic,
//                             color: neonShade,
//                           ),
//                           startRecording: () {
//                             setState(() => isRecording = true);
//                           },
//                           stopRecording: (time) {
//                             setState(() => isRecording = false);
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//           )
//         ],
//       ),
//     );
//   }

//   Widget _buildRecordingUI() {
//     return Container(
//       decoration: BoxDecoration(
//         color: kwhite,
//         borderRadius: kBorderRadius25,
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.mic, color: neonShade),
//           SizedBox(width: 8.w),
//           Text(
//             'Recording...',
//             style: textStyle1.copyWith(color: neonShade),
//           ),
//         ],
//       ),
//     );
//   }

//   void onChanged(String value) {
//     if (value == '') {
//       setState(() {
//         maxLines = 1;
//       });
//       return;
//     }

//     TextSpan span = TextSpan(
//       style: textStyle1.copyWith(color: kblack),
//       text: value,
//     );

//     TextPainter tp = TextPainter(
//       text: span,
//       textDirection: TextDirection.ltr,
//       maxLines: maxAllowedLines,
//     );

//     tp.layout(maxWidth: MediaQuery.of(context).size.width - ((16 + 24) * 3));

//     if (tp.didExceedMaxLines) {
//       setState(() {
//         maxLines = maxAllowedLines;
//       });
//     } else {
//       setState(() {
//         maxLines = tp.computeLineMetrics().length;
//       });
//     }
//   }
// }
