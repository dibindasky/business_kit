import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/file_message/image_messge_card.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/file_message/pdf_message_card.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/mentions/mentions_text.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/reaction/message_reaction.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/message_read_marker.dart';
import 'package:bizkit/module/task/domain/model/chat/message.dart';
import 'package:bizkit/utils/clipper/chat_clipper.dart';
import 'package:bizkit/utils/clipper/chat_pol_clipper.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../widgets/message_selection/message_selection.dart';

class FileMessageCard extends StatelessWidget {
  const FileMessageCard({super.key, required this.message});

  final Message message;

  @override
  Widget build(BuildContext context) {
    final message = this.message.file;
    final sender = message!.sender;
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
            final type =
                controller.getTypeOfFile((message.file ?? '').split('.').last);
            if (controller.selectedMessages.isNotEmpty) {
              controller.selectOrUnselectMessage(message: this.message);
            } else if (type == 'pdf') {
              if (!selected) {
                GoRouter.of(context).pushNamed(Routes.pdfPreview, extra: {
                  'filePath': message.filePath,
                  'label': message.message ?? 'Document'
                });
              }
            } else if (type == 'image') {
              if (message.filePath?.isNotEmpty ?? false) {
                if (!selected) {
                  GoRouter.of(context)
                      .pushNamed(Routes.slidablePhotoGallery, extra: {
                    'initial': 0,
                    'memory': false,
                    'file': true,
                    'images': [message.filePath!]
                  });
                }
              } else {
                controller.downloadFile(message.messageId);
              }
            }
          },
          child: FadeIn(
            animate: true,
            child: ColoredBox(
              color: selected ? kneon.withOpacity(0.4) : knill,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.0.w),
                child: MessageWithReactions(
                  message: this.message,
                  sender: message.sender,
                  showReactionButton:
                      selected && (controller.selectedMessages.length == 1),
                  onReactionSelected: (value) {},
                  child: Align(
                    alignment: message.fileType == 'pdf' && sender
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(
                          top: 5.0.w,
                          bottom: 0.w,
                          left: sender ? 50.w : 0.w,
                          right: !sender ? 50.w : 0.w),
                      child: ClipPath(
                        clipper: ChatBubbleClipper(isSender: sender),
                        child: AnimatedContainer(
                          color: sender ? kneonShade2 : kwhite,
                          duration: const Duration(milliseconds: 300),
                          padding: EdgeInsets.only(
                              left: !sender ? 15.w : 5.w,
                              right: sender ? 15.w : 5.w,
                              top: sender ? 5.w : 0.w,
                              bottom: 0.h),
                          width: message.fileType == 'pdf' ? 150.h : null,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sender
                                  ? kempty
                                  : Text(
                                      message.username ?? '',
                                      style: textThinStyle1.copyWith(
                                          fontSize: 8.sp, color: kblack),
                                    ),
                              message.fileType == 'pdf'
                                  ? PdfMessageCard(message: message)
                                  : message.fileType == 'jpg' ||
                                          message.fileType == 'png' ||
                                          message.fileType == 'image'
                                      ? ImageMessageCard(message: message)
                                      : Text('Unknown file type',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(
                                                  color:
                                                      sender ? kwhite : kblack,
                                                  fontSize: 13)),
                              adjustHieght(5.h),
                              message.message?.isEmpty ?? true
                                  ? kempty
                                  : ColoredMentionsText(
                                      message: message.message ?? '',
                                      mentionIndices:
                                          this.message.mentionIndexes,
                                      textStyle: textStyle1.copyWith(
                                          color:
                                              message.sender ? kwhite : kblack),
                                    ),
                              // : Text(message.message ?? "",
                              //     style: Theme.of(context)
                              //         .textTheme
                              //         .displaySmall
                              //         ?.copyWith(
                              //             color: sender ? kwhite : kblack)),
                              Align(
                                alignment: Alignment.bottomRight,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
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
                                            message: this.message,
                                            read: message.readByAll ?? false,
                                            pending:
                                                message.messageId?.isEmpty ??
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
          ),
        );
      },
    );
  }
}
