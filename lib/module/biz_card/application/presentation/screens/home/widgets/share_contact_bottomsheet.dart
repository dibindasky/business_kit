import 'dart:convert';
import 'dart:developer';

import 'package:bizkit/module/biz_card/application/controller/card/create_controller.dart';
import 'package:bizkit/module/biz_card/application/controller/contacts/contacts_controller.dart';
import 'package:bizkit/module/biz_card/domain/model/contact/share_card_contact/share_card_contact.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/text_field/textform_field.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:bizkit/utils/validators/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ShareCardThroughContactBottomSheet extends StatelessWidget {
  const ShareCardThroughContactBottomSheet({super.key, required this.cardId});

  final String cardId;

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => ContactsController());
    log('BIZCARD ID ===> $cardId');
    return Container(
      height: 500,
      width: double.infinity,
      color: Theme.of(context).scaffoldBackgroundColor,
      child: GetBuilder<ContactsController>(
          id: 'share_contact',
          builder: (controller) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15),
                  child: CustomTextFormField(
                    labelText: 'Search contacts',
                    onChanaged: (value) {
                      controller.searchContact(value);
                    },
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: controller.firstLoading.value
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 3,
                                ),
                              ),
                              adjustHieght(20),
                              Text(
                                'syncing contacts...',
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.displaySmall,
                              )
                            ],
                          )
                        : controller.fetchingLoading.value
                            ? ShimmerLoader(
                                itemCount: 40,
                                height: 50.h,
                                width: double.infinity,
                                seprator: kHeight5)
                            : controller.contactList.isEmpty
                                ? Center(
                                    child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'No Contacts Found',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                      ),
                                      IconButton(
                                        onPressed: () {
                                          controller.getConnections(true);
                                        },
                                        icon: const Icon(Icons.refresh_sharp),
                                        color: kneonShade,
                                      ),
                                    ],
                                  ))
                                : ListView.builder(
                                    itemCount: controller.contactList.length,
                                    itemBuilder: (context, index) {
                                      final data =
                                          controller.contactList[index];
                                      final selected = (controller
                                                  .shareCardContactModel
                                                  .value
                                                  .contacts ??
                                              <ShareCardContact>[])
                                          .any((element) =>
                                              element.email == data.email &&
                                              element.phoneNumber ==
                                                  data.phoneNumber);

                                      final bool netWorkProtileUrl =
                                          isURLValid(data.profilePicture ?? '');

                                      return ListTile(
                                          onTap: () => controller
                                              .addOrRemoveContactToList(
                                                  model: data,
                                                  selected: selected),
                                          title: Text(
                                            data.name ?? '',
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall,
                                          ),
                                          subtitle: Text(
                                            (data.connectionId?.isNotEmpty ??
                                                    false)
                                                ? 'Connection'
                                                : (data.userId?.isNotEmpty ??
                                                        false)
                                                    ? "Bizkit User"
                                                    : "Non Bizkit User",
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall
                                                ?.copyWith(
                                                    color: (data.userId
                                                                ?.isNotEmpty ??
                                                            false)
                                                        ? kneonShade
                                                        : kgrey),
                                          ),
                                          leading: (data.profilePicture ==
                                                      null ||
                                                  data.profilePicture!.isEmpty)
                                              ? const CircleAvatar(
                                                  backgroundColor: kblack,
                                                  child: Icon(
                                                      Iconsax.profile_2user,
                                                      color: kGreyNormal),
                                                )
                                              : netWorkProtileUrl
                                                  ? CircleAvatar(
                                                      child:
                                                          NetworkImageWithLoader(
                                                        data.profilePicture ??
                                                            '',
                                                        radius: 50,
                                                      ),
                                                    )
                                                  : CircleAvatar(
                                                      backgroundColor: kblack,
                                                      backgroundImage: MemoryImage(
                                                          base64Decode(
                                                              data.profilePicture ??
                                                                  '')),
                                                    ),
                                          trailing: Wrap(
                                            children: [
                                              selected
                                                  ? const Icon(Icons.check_box,
                                                      color: kneonShade)
                                                  : const Icon(Icons
                                                      .check_box_outline_blank),
                                            ],
                                          ));
                                    },
                                  ),
                  ),
                ),
                Obx(() {
                  return Padding(
                    padding: const EdgeInsets.all(10),
                    child: GestureDetector(
                      onTap: () {
                        controller.shareCardToContacts(context, cardId: cardId);
                        Get.find<CardController>()
                            .updateShareCount(cardId: cardId);
                      },
                      child: Container(
                        width: double.infinity,
                        height: 45,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: kneonShade),
                        child: Center(
                            child: Text(
                          controller.cardSharingLoading.value
                              ? 'Loading.....'
                              : 'Share card',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(fontSize: 14),
                        )),
                      ),
                    ),
                  );
                }),
                kHeight5,
              ],
            );
          }),
    );
  }
}
