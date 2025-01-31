import 'dart:convert';
import 'package:bizkit/core/routes/fade_transition/fade_transition.dart';
import 'package:bizkit/module/biz_card/application/controller/text_extraction/text_extraction_controller.dart';
import 'package:bizkit/module/biz_card/application/controller/received_card/received_card_controller.dart';
import 'package:bizkit/module/biz_card/application/presentation/screens2/card_create/widgets/last_skip_and_continue.dart';
import 'package:bizkit/module/biz_card/domain/model/cards/image_card/image_card.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/image_preview.dart';
import 'package:bizkit/module/biz_card/domain/model/received_cards/visiting_card_edit_model/visiting_card_edit_model.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/image_picker/image_picker.dart';
import 'package:bizkit/utils/show_dialogue/confirmation_dialog.dart';
import 'package:bizkit/utils/show_dialogue/show_dailogue.dart';
import 'package:bizkit/utils/text_field/textform_field.dart';
import 'package:bizkit/utils/validators/validators.dart';
import 'package:bizkit/utils/widgets/popup_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CardSecondUpdation extends StatefulWidget {
  const CardSecondUpdation({
    super.key,
  });
  //final SecondCardNew secondCard;

  @override
  State<CardSecondUpdation> createState() => _CardSecondUpdationState();
}

class _CardSecondUpdationState extends State<CardSecondUpdation> {
  List<String> selfieBase64List = [];
  String? base64imagecard;
  final cardTextExtractionController = Get.find<CardTextExtractionController>();
  final visitingCardController = Get.find<ReceivedCardController>();
  @override
  void initState() {
    setState(() {});
    visitingCardController.nameController.text =
        visitingCardController.visitingCardDetails.value.name ?? '';
    visitingCardController.companyNameController.text =
        visitingCardController.visitingCardDetails.value.company ?? '';
    visitingCardController.emailController.text =
        visitingCardController.visitingCardDetails.value.email ?? '';
    visitingCardController.phoneController.text =
        visitingCardController.visitingCardDetails.value.phoneNumber ?? '';
    visitingCardController.designationController.text =
        visitingCardController.visitingCardDetails.value.designation ?? '';
    visitingCardController.locationController.text =
        visitingCardController.visitingCardDetails.value.location ?? '';
    visitingCardController.occasionController.text =
        visitingCardController.visitingCardDetails.value.occation ?? '';
    visitingCardController.occupationController.text =
        visitingCardController.visitingCardDetails.value.occupation ?? '';
    visitingCardController.notesController.text =
        visitingCardController.visitingCardDetails.value.notes ?? '';
    visitingCardController.websiteController.text =
        visitingCardController.visitingCardDetails.value.website ?? '';
    visitingCardController.editCardImage.value =
        visitingCardController.visitingCardDetails.value.cardImage ?? "";

    // newImageList = [];
    // if (widget.secondCard.selfie != null ||
    //     widget.secondCard.selfie!.isNotEmpty) {
    //   for (var image in widget.secondCard.selfie!) {
    //     String im = image.image!;
    //     im = im.startsWith('data') ? im.substring(22) : im;
    //     selfieBase64List.add(im);
    //   }
    // }
    // if (widget.secondCard.image != null ||
    //     widget.secondCard.selfie!.isNotEmpty) {
    //   base64imagecard = widget.secondCard.image ?? "";
    //   base64imagecard =
    //       base64imagecard!.replaceFirst(RegExp(r'data:image/jpg;base64,'), '');
    // }
    // if (widget.secondCard.selfie != null) {
    //   log('id ${widget.secondCard.selfie?.length}', name: 'sefie image legth');
    //   imageList = widget.secondCard.selfie ?? <Selfie>[];
    //   log('${imageList.length}', name: 'imageList  legth');
    // }
    super.initState();
    // log('${selfieBase64List.length}', name: 'selfieBase64List');
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScopeNode focusScope = FocusScope.of(context);
        if (!focusScope.hasPrimaryFocus) {
          focusScope.unfocus();
        }
      },
      child: Scaffold(
        // appBar: AppBar(
        //   leading: IconButton(
        //     onPressed: () {
        //       Navigator.pop(context);
        //     },
        //     icon: const Icon(Icons.keyboard_arrow_left_outlined),
        //   ),
        //   title: Text(
        //     'Update received card',
        //     style: Theme.of(context).textTheme.titleMedium,
        //   ),
        //   backgroundColor: knill,
        // ),
        body: SafeArea(
          child: Column(
            children: [
              const PopupBackButton(
                title: 'Update Received Card',
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        adjustHieght(10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Received card image',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            visitingCardController.editCardImage.value == '' ||
                                    visitingCardController
                                            .editCardImage.value ==
                                        null
                                ? SizedBox(
                                    height: 30,
                                    width: 30,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: ColoredBox(
                                        color: neonShade,
                                        child: IconButton(
                                          padding: EdgeInsets.zero,
                                          onPressed: () {
                                            cameraAndGalleryPickImage(
                                              context: context,
                                              onPressCam: () async {
                                                final img =
                                                    await ImagePickerClass
                                                        .getImage(camera: true);
                                                if (img != null) {
                                                  // imageList.insert(0, Selfie(selfie: img.base64));
                                                  // newImageList.add(Selfie(selfie: img.base64));
                                                  visitingCardController
                                                      .editCardImage
                                                      .value = img.base64 ?? '';

                                                  setState(() {});
                                                }
                                              },
                                              onPressGallery: () async {
                                                final img =
                                                    await ImagePickerClass
                                                        .getImage(
                                                            camera: false);
                                                if (img != null) {
                                                  // imageList.insert(0, Selfie(selfie: img.base64));
                                                  // newImageList.add(Selfie(selfie: img.base64));
                                                  visitingCardController
                                                      .editCardImage
                                                      .value = img.base64 ?? '';

                                                  setState(() {});
                                                }
                                              },
                                            );
                                          },
                                          icon: const Icon(
                                            size: 20,
                                            color: kwhite,
                                            Icons.add,
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                : SizedBox()
                          ],
                        ),
                        adjustHieght(20),
                        visitingCardController.editCardImage.value == '' ||
                                visitingCardController.editCardImage.value ==
                                    null
                            ? const SizedBox()
                            : Stack(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.of(context).push(
                                        cardFadePageRoute(ScreenImagePreview(
                                            image: visitingCardController
                                                .editCardImage.value)),
                                      );
                                    },
                                    child: Container(
                                      height: kwidth * 0.60,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        image: isURLValid(visitingCardController
                                                .editCardImage.value)
                                            ? DecorationImage(
                                                image: NetworkImage(
                                                    visitingCardController
                                                            .visitingCardDetails
                                                            .value
                                                            .cardImage ??
                                                        ''),
                                                onError: (exception,
                                                        stackTrace) =>
                                                    const Icon(Icons
                                                        .image_not_supported_outlined),
                                                fit: BoxFit.cover,
                                              )
                                            : DecorationImage(
                                                image: MemoryImage(base64Decode(
                                                    visitingCardController
                                                        .editCardImage.value)),
                                                onError: (exception,
                                                        stackTrace) =>
                                                    const Icon(Icons
                                                        .image_not_supported_outlined),
                                                fit: BoxFit.cover,
                                              ),
                                      ),
                                      // Image.memory(
                                      //               image,
                                      //               errorBuilder: (context, error, stackTrace) =>
                                      //                   const Icon(Icons.image_not_supported_outlined),
                                      //               fit: BoxFit.cover,
                                      //             )
                                      // child: visitingCardController
                                      //             .visitingCardDetails.value.cardImage ==
                                      //         ''
                                      //     ? kempty
                                      //     : Image.memory(base64Decode(visitingCardController
                                      //             .visitingCardDetails.value.cardImage ??
                                      //         '')),
                                    ),
                                  ),
                                  Positioned(
                                    right: 10,
                                    bottom: 10,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(15),
                                      child: ColoredBox(
                                        color: neonShade,
                                        child: IconButton(
                                          onPressed: () {
                                            showCustomConfirmationDialogue(
                                              context: context,
                                              buttonText: 'Delete',
                                              description:
                                                  'Are you sure you want to delete this image',
                                              title: 'Delete Confirmation',
                                              onTap: () {
                                                visitingCardController
                                                    .editCardImage.value = '';
                                                setState(() {});
                                              },
                                            );
                                          },
                                          icon: const Icon(
                                            size: 30,
                                            color: kwhite,
                                            Icons.delete,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                        adjustHieght(20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Selfie image',
                                style: Theme.of(context).textTheme.titleMedium),
                            visitingCardController.selfiesListForEdit.isEmpty
                                ? SizedBox(
                                    height: 30,
                                    width: 30,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: ColoredBox(
                                        color: neonShade,
                                        child: IconButton(
                                          padding: EdgeInsets.zero,
                                          onPressed: () {
                                            cameraAndGalleryPickImage(
                                              context: context,
                                              onPressCam: () async {
                                                final img =
                                                    await ImagePickerClass
                                                        .getImage(camera: true);
                                                if (img != null) {
                                                  // imageList.insert(0, Selfie(selfie: img.base64));
                                                  // newImageList.add(Selfie(selfie: img.base64));
                                                  visitingCardController
                                                      .selfiesListForEdit
                                                      .add(ImageCard(
                                                          image: img.base64 ??
                                                              ''));
                                                  setState(() {});
                                                }
                                              },
                                              onPressGallery: () async {
                                                final img =
                                                    await ImagePickerClass
                                                        .getImage(
                                                            camera: false);
                                                if (img != null) {
                                                  // imageList.insert(0, Selfie(selfie: img.base64));
                                                  // newImageList.add(Selfie(selfie: img.base64));
                                                  visitingCardController
                                                      .selfiesListForEdit
                                                      .add(ImageCard(
                                                          image: img.base64 ??
                                                              ''));
                                                  setState(() {});
                                                }
                                              },
                                            );
                                          },
                                          icon: const Icon(
                                            size: 20,
                                            color: kwhite,
                                            Icons.add,
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                :const SizedBox(),
                          ],
                        ),
                        adjustHieght(20),
                        Obx(
                          () => (visitingCardController.visitingCardDetails
                                      .value.selfie?.isEmpty ??
                                  false)
                              ? const Text('Selfie image is empty')
                              :visitingCardController.selfiesListForEdit.isEmpty
                                ?const SizedBox(): Stack(
                                  children: [
                                    SizedBox(
                                      height: 170.dm,
                                      child: ListView.separated(
                                        separatorBuilder: (context, index) {
                                          return adjustWidth(10);
                                        },
                                        scrollDirection: Axis.horizontal,
                                        itemCount: visitingCardController
                                            .selfiesListForEdit.length,
                                        itemBuilder: (context, index) {
                                          //  final imageSelfie = imageList[index];
                                          // if (imageSelfie.selfie == null) {
                                          //   return kempty;
                                          // }
                                          return Stack(
                                            children: [
                                              InkWell(
                                                onTap: () {
                                                  // Navigator.push(
                                                  //   context,
                                                  //   MaterialPageRoute(
                                                  //     builder: (context) =>
                                                  //         SlidablePhotoGallery(
                                                  //       images: imageList
                                                  //           .map((e) => e.selfie!)
                                                  //           .toList(),
                                                  //       initialIndex: index,
                                                  //     ),
                                                  //   ),
                                                  // );
                                                },
                                                child: visitingCardController
                                                        .selfiesListForEdit[
                                                            index]
                                                        .networkImage
                                                    ? AspectRatio(
                                                        aspectRatio: 1.3 / 1,
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(20),
                                                          child: SizedBox(
                                                            width: 300.dm,
                                                            height: 170.dm,
                                                            child:
                                                                Image.network(
                                                              visitingCardController
                                                                      .selfiesListForEdit[
                                                                          index]
                                                                      .image ??
                                                                  '',
                                                              fit: BoxFit.cover,
                                                              errorBuilder:
                                                                  (context,
                                                                      error,
                                                                      stackTrace) {
                                                                return const Icon(
                                                                    Icons
                                                                        .error);
                                                              },
                                                            ),
                                                          ),
                                                        ),
                                                      )
                                                    : Obx(() => AspectRatio(
                                                          aspectRatio: 1.3 / 1,
                                                          child: ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        20),
                                                            child: SizedBox(
                                                              width: 300.dm,
                                                              height: 170.dm,
                                                              child:
                                                                  Image.memory(
                                                                base64Decode(visitingCardController
                                                                        .selfiesListForEdit[
                                                                            index]
                                                                        .image ??
                                                                    ''),
                                                                fit: BoxFit
                                                                    .cover,
                                                                errorBuilder:
                                                                    (context,
                                                                        error,
                                                                        stackTrace) {
                                                                  return const Icon(
                                                                      Icons
                                                                          .error);
                                                                },
                                                              ),
                                                            ),
                                                          ),
                                                        )),
                                              ),
                                              Positioned(
                                                top: 10,
                                                right: 10,
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  child: ColoredBox(
                                                    color: neonShade,
                                                    child: IconButton(
                                                      onPressed: () {
                                                        showCustomConfirmationDialogue(
                                                          context: context,
                                                          buttonText: 'Delete',
                                                          description:
                                                              'Are you sure you want to delete this image',
                                                          title:
                                                              'Delete Confirmation',
                                                          onTap: () {
                                                            visitingCardController
                                                                .selfiesListForEdit
                                                                .removeWhere(
                                                              (element) =>
                                                                  element ==
                                                                  visitingCardController
                                                                          .selfiesListForEdit[
                                                                      index],
                                                            );
                                                          },
                                                        );
                                                      },
                                                      icon: const Icon(
                                                        size: 30,
                                                        color: kwhite,
                                                        Icons.delete,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                        kHeight15,
                        Form(
                          //key: context.read<CardSecondBloc>().cardUpdateKey,
                          child: Column(
                            children: [
                              adjustHieght(khieght * 0.008),
                              CustomTextFormField(
                                textCapitalization: TextCapitalization.words,
                                validate: Validate.notNull,
                                labelText: 'Name',
                                controller:
                                    visitingCardController.nameController,
                                // controller:
                                //     context.read<CardSecondBloc>().updateNameController,
                                inputType: TextInputType.name,
                              ),
                              CustomTextFormField(
                                textCapitalization: TextCapitalization.words,
                                //validate: Validate.notNull,
                                labelText: 'Company',
                                // controller: context
                                //     .read<CardSecondBloc>()
                                //     .updateCompanyController,
                                controller: visitingCardController
                                    .companyNameController,
                                inputType: TextInputType.name,
                              ),
                              CustomTextFormField(
                                textCapitalization: TextCapitalization.none,
                                validate: Validate.ifValidEmail,
                                labelText: 'Email',
                                controller:
                                    visitingCardController.emailController,
                                // controller: context
                                //     .read<CardSecondBloc>()
                                //     .updateEmailController,
                                inputType: TextInputType.emailAddress,
                              ),
                              CustomTextFormField(
                                maxlegth: 10,
                                validate: Validate.ifValidnumber,
                                labelText: 'Phone number',
                                controller:
                                    visitingCardController.phoneController,
                                // controller: context
                                //     .read<CardSecondBloc>()
                                //     .updatephoneController,
                                inputType: TextInputType.number,
                              ),
                              CustomTextFormField(
                                validate: Validate.ifValidWebsite,
                                labelText: 'Website',
                                controller:
                                    visitingCardController.websiteController,
                                // controller: context
                                //     .read<CardSecondBloc>()
                                //     .updatewebSiteController,
                                inputType: TextInputType.emailAddress,
                              ),
                              CustomTextFormField(
                                textCapitalization: TextCapitalization.words,
                                // validate: Validate.notNull,
                                labelText: 'Designation',
                                controller: visitingCardController
                                    .designationController,
                                // controller: context
                                //     .read<CardSecondBloc>()
                                //     .updatedesignationController,
                                inputType: TextInputType.name,
                              ),
                              CustomTextFormField(
                                maxLines: 2,
                                textCapitalization: TextCapitalization.words,
                                // validate: Validate.notNull,
                                labelText: 'Location',
                                controller:
                                    visitingCardController.locationController,
                                // controller: context
                                //     .read<CardSecondBloc>()
                                //     .updatelocatioNController,
                                inputType: TextInputType.name,
                              ),
                              CustomTextFormField(
                                textCapitalization: TextCapitalization.words,
                                labelText: 'Occasion',
                                controller:
                                    visitingCardController.occasionController,
                                // controller: context
                                //     .read<CardSecondBloc>()
                                //     .updateoccationController,
                                inputType: TextInputType.name,
                              ),
                              // CustomTextFormField(
                              //   //validate: Validate.notNull,
                              //   labelText: 'Occupation',
                              //   controller: visitingCardController.occupationController,
                              //   // controller: context
                              //   //     .read<CardSecondBloc>()
                              //   //     .updateoccupationController,
                              //   inputType: TextInputType.name,
                              // ),
                              CustomTextFormField(
                                textCapitalization: TextCapitalization.words,
                                //validate: Validate.notNull,
                                labelText: 'Notes',
                                controller:
                                    visitingCardController.notesController,
                                // controller: context
                                //     .read<CardSecondBloc>()
                                //     .updatenotesController,
                                inputType: TextInputType.name,
                              ),
                              adjustHieght(20),
                              CardLastSkipContinueButtons(
                                continueText: '  Save  ',
                                onTap: () {
                                  // final cardImage = visitingCardController
                                  //                 .visitingCardDetails
                                  //                 .value
                                  //                 .cardImage;
                                  visitingCardController.editVisitingCard(
                                      context: context);
                                },
                              ),
                              adjustHieght(40)
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
