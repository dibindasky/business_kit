import 'package:bizkit/module/task/application/controller/chat/chat_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MentionListData extends StatelessWidget {
  const MentionListData({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final chatController = Get.find<ChatController>();
    return Align(
      alignment: Alignment.bottomCenter,
      child: Obx(() => AnimatedContainer(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.symmetric(vertical: 10),
            height: chatController.showMentionList.isEmpty ? 0 : null,
            duration: const Duration(milliseconds: 500),
            decoration:
                BoxDecoration(borderRadius: kBorderRadius10, color: kwhite),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                chatController.showMentionList.length,
                (index) {
                  final user = chatController.showMentionList[index];
                  return GestureDetector(
                    onTap: () {
                      chatController.markMention(user);
                    },
                    child: Container(
                      color: kwhite,
                      padding: const EdgeInsets.symmetric(
                          vertical: 0, horizontal: 20),
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (index != 0)
                            const Divider(
                              thickness: 0.3,
                            ),
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 10,
                                child: NetworkImageWithLoader(
                                    user.profilePicture ?? ''),
                              ),
                              adjustWidth(10),
                              Text(user.name ?? "",
                                  style:
                                      Theme.of(context).textTheme.displaySmall),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          )),
    );
  }
}
