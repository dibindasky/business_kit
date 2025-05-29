import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/chat_bubble/chat_bubble.dart';
import 'package:bizkit/module/task/application/presentation/screens/chat/widgets/mentions/mention_selection_list.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/text_field/textform_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class ScreenChatMessageEdit extends StatelessWidget {
  const ScreenChatMessageEdit({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ChatController>();
    return PopScope(
      onPopInvoked: (didPop) {
        if (didPop) {
          controller.clearMentionsAfterEdit();
          return;
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Edit Message'),
        ),
        body: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // ChatBubble(
                //   message: controller.editingMessage!,
                //   fromEdit: true,
                // ),
                adjustHieght(10),
                const MentionListData(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: CustomTextFormField(
                          textInputAction: TextInputAction.newline,
                          labelText: '',
                          autofocus: true,
                          controller: controller.controller,
                          minLines: 1,
                          maxLines: 10,
                          onChanaged: (value) {
                            controller.checkForMentions(value);
                          },
                        ),
                      ),
                      adjustWidth(10),
                      InkWell(
                        onTap: () {
                          controller.editTextMessage();
                          GoRouter.of(context).pop();
                        },
                        child: const Icon(Icons.send),
                      )
                    ],
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
