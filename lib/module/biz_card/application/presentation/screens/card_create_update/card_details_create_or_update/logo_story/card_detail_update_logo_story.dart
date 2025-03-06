// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/biz_card/application/controller/card/business_details.dart';
import 'package:bizkit/module/biz_card/application/controller/card/create_controller.dart';
import 'package:bizkit/module/biz_card/application/presentation/screens/card_create_update/widgets/skip_or_continue_button.dart';
import 'package:bizkit/module/biz_card/domain/model/cards/image_card/image_card.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/image_croper.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/show_dialogue/confirmation_dialog.dart';
import 'package:bizkit/utils/show_dialogue/show_dailogue.dart';
import 'package:bizkit/utils/text_field/textform_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

class CardUpdateLogoStoryDetails extends StatefulWidget {
  const CardUpdateLogoStoryDetails({super.key});

  @override
  State<CardUpdateLogoStoryDetails> createState() =>
      _CardUpdateLogoStoryDetailsState();
}

class _CardUpdateLogoStoryDetailsState
    extends State<CardUpdateLogoStoryDetails> {
  GlobalKey<FormState> logokey = GlobalKey<FormState>();
  bool showLogoError = false;

  @override
  Widget build(BuildContext context) {
    final businessController = Get.find<BusinesDetailsController>();
    return GestureDetector(
      onTap: () {
        FocusScopeNode focusScopeNode = FocusScope.of(context);
        if (!focusScopeNode.hasPrimaryFocus) {
          focusScopeNode.unfocus();
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: ListView(
          children: [
            Text('Logo', style: Theme.of(context).textTheme.bodyLarge),
            adjustHieght(khieght * .02),
            // logo
            Center(
              child: InkWell(
                onTap: () {
                  cameraAndGalleryPickImage(
                    context: context,
                    onPressCam: () async {
                      final pickedImage = await pickImageFromGallery(
                          source: ImageSource.camera);
                      if (pickedImage != null) {
                        Uint8List imageBytes = await pickedImage.readAsBytes();
                        final croppedImage = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                Croper(imageToCrop: imageBytes),
                          ),
                        );
                        if (croppedImage != null) {
                          businessController.logoImage.value.image =
                              croppedImage;
                        }
                      }
                    },
                    onPressGallery: () async {
                      final pickedImage = await pickImageFromGallery();
                      if (pickedImage != null) {
                        Uint8List imageBytes = await pickedImage.readAsBytes();
                        final croppedImage = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                Croper(imageToCrop: imageBytes),
                          ),
                        );
                        if (croppedImage != null) {
                          businessController.logoImage.value.image =
                              croppedImage;
                        }
                      }
                    },
                    tittle: 'Choose image',
                  );
                },
                child: Obx(() => Container(
                      decoration: BoxDecoration(
                          border: Border.all(
                            color: businessController.logoImage.value.image ==
                                        null &&
                                    showLogoError
                                ? kred
                                : kGreyNormal.withOpacity(0.4),
                          ),
                          borderRadius: kBorderRadius15),
                      child: Obx(
                        () => businessController.logoLoading.value
                            ? const Center(
                                child: CircularProgressIndicator(),
                              )
                            : Stack(
                                children: [
                                  AspectRatio(
                                    aspectRatio: 16 / 9,
                                    child: SizedBox(
                                      width: double.infinity,
                                      child: businessController
                                                      .logoImage.value !=
                                                  null &&
                                              businessController
                                                      .logoImage.value.image !=
                                                  null
                                          ? InkWell(
                                              onTap: () {
                                                GoRouter.of(context).pushNamed(
                                                    Routes.slidablePhotoGallery,
                                                    extra: {
                                                      'images': [
                                                        businessController
                                                            .logoImage
                                                            .value
                                                            .image!
                                                      ],
                                                      'initial': 0,
                                                      'memory':
                                                          businessController
                                                                  .logoImage
                                                                  .value
                                                                  .networkImage
                                                              ? false
                                                              : true,
                                                    });
                                              },
                                              child: businessController
                                                      .logoImage
                                                      .value
                                                      .networkImage
                                                  ? NetworkImageWithLoader(
                                                      businessController
                                                              .logoImage
                                                              .value
                                                              .image ??
                                                          '',
                                                      fit: BoxFit.cover)
                                                  : ClipRRect(
                                                      borderRadius:
                                                          kBorderRadius15,
                                                      child: Image.memory(
                                                        base64.decode(
                                                            businessController
                                                                    .logoImage
                                                                    .value
                                                                    .image ??
                                                                ''),
                                                        fit: BoxFit.cover,
                                                        height: 200,
                                                        width: double.infinity,
                                                      ),
                                                    ),
                                            )
                                          : Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                SizedBox(
                                                  width: 32.dm,
                                                  height: 32.dm,
                                                  child: const CircleAvatar(
                                                    child: Icon(Icons.add),
                                                  ),
                                                ),
                                                Text(
                                                  'Add logo from file',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .displaySmall,
                                                ),
                                              ],
                                            ),
                                    ),
                                  ),
                                  businessController.logoImage.value.image !=
                                          null
                                      ? Positioned(
                                          top: 5,
                                          right: 5,
                                          child: GestureDetector(
                                              onTap: () {
                                                showCustomConfirmationDialogue(
                                                  context: context,
                                                  buttonText: 'Delete',
                                                  title: 'Delete Confirmation',
                                                  description:
                                                      'Are you sure you want to delete this logo image ?',
                                                  onTap: () {
                                                    businessController.logoImage
                                                        .value = ImageCard();
                                                  },
                                                );
                                              },
                                              child: const CircleAvatar(
                                                child: Icon(Icons.delete),
                                              )),
                                        )
                                      : kempty,
                                  businessController.logoImage.value.image !=
                                          null
                                      ? Positioned(
                                          bottom: 5,
                                          right: 5,
                                          child: ClipRRect(
                                            borderRadius: kBorderRadius10,
                                            child: InkWell(
                                              onTap: () {
                                                cameraAndGalleryPickImage(
                                                  context: context,
                                                  onPressCam: () {
                                                    businessController
                                                        .logImageAdding(true);
                                                  },
                                                  onPressGallery: () async {
                                                    final pickedImage =
                                                        await pickImageFromGallery();
                                                    if (pickedImage != null) {
                                                      Uint8List imageBytes =
                                                          await pickedImage
                                                              .readAsBytes();
                                                      // Pass the image to the cropper
                                                      final croppedImage =
                                                          await Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                          builder: (context) =>
                                                              Croper(
                                                                  imageToCrop:
                                                                      imageBytes),
                                                        ),
                                                      );
                                                      if (croppedImage !=
                                                          null) {
                                                        businessController
                                                                .logoImage
                                                                .value
                                                                .image =
                                                            croppedImage;
                                                      }
                                                    }
                                                  },
                                                  tittle: 'Choose image',
                                                );
                                              },
                                              child: const CircleAvatar(
                                                radius: 30,
                                                child: Icon(
                                                    Icons.add_a_photo_outlined),
                                              ),
                                            ),
                                          ),
                                        )
                                      : kempty
                                ],
                              ),
                      ),
                    )),
              ),
            ),
            adjustHieght(khieght * .01),
            AnimatedOpacity(
              duration: const Duration(milliseconds: 500),
              opacity: showLogoError ? 1.0 : 0.0,
              child: Center(
                child: Text(
                  'Please upload a logo',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: kred,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600),
                ),
              ),
            ),

            adjustHieght(khieght * .01),
            Text(
              'Logo story',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            adjustHieght(khieght * .02),
            // logo story
            Form(
              key: logokey,
              child: CustomTextFormField(
                validate: Validate.notNull,
                controller: businessController.businessLogoLebel,
                maxLines: 10,
                labelText: 'Logo Story',
                textCapitalization: TextCapitalization.sentences,
                hintStyle: Theme.of(context)
                    .textTheme
                    .displaySmall
                    ?.copyWith(color: kGreyNormal),
                hintText:
                    "Your logo has been made with so much of thoughts and is designed to inspire. I'm sure that there is a story/ deep meaning behind your logo. This is one of the few places where you can impress the receiver of your card about the foundation of your logo.\n\nEnter Logo Story (Max: 500 characters)",
              ),
            ),
            adjustHieght(khieght * .04),
            Obx(
              () => businessController.isLoading.value
                  ? const LoadingAnimation()
                  : SkipOrContinueButtons(
                      continueText: 'Update',
                      onTap: () {
                        FocusScope.of(context).unfocus();
                        if (businessController.logoImage.value.image == null &&
                            Get.find<CardController>()
                                    .bizcardDetail
                                    .value
                                    .businessDetails
                                    ?.businessLogo !=
                                null) {
                          businessController.deleteLogoImageFromCard(
                              context: context);
                          return;
                        }
                        if (businessController.logoImage.value.image == null) {
                          setState(() {
                            showLogoError = true;
                          });
                        } else {
                          setState(() {
                            showLogoError = false;
                          });
                        }

                        if (logokey.currentState!.validate()) {
                          businessController.logoAdd(context: context);
                        }
                      }),
            ),
            adjustHieght(khieght * .1),
          ],
        ),
      ),
    );
  }

  Future<File?> pickImageFromGallery(
      {ImageSource source = ImageSource.gallery}) async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      return File(pickedFile.path);
    } else {
      return null;
    }
  }
}
