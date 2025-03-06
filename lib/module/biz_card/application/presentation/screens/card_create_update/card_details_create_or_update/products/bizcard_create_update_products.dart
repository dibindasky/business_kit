import 'dart:convert';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/biz_card/application/controller/card/business_details.dart';
import 'package:bizkit/module/biz_card/domain/model/cards/card_detail_model/product.dart';
import 'package:bizkit/module/biz_card/domain/model/cards/image_card/image_card.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:bizkit/utils/image_picker/image_picker.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/show_dialogue/confirmation_dialog.dart';
import 'package:bizkit/utils/show_dialogue/show_dailogue.dart';
import 'package:bizkit/utils/text_field/textform_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class BizcardProductCreateUpdateScreen extends StatefulWidget {
  const BizcardProductCreateUpdateScreen(
      {Key? key, this.product, this.selctedIndex})
      : super(key: key);

  final Product? product;
  final int? selctedIndex;

  @override
  State<BizcardProductCreateUpdateScreen> createState() =>
      _BizcardProductCreateUpdateScreenState();
}

class _BizcardProductCreateUpdateScreenState
    extends State<BizcardProductCreateUpdateScreen> {
  final businessController = Get.find<BusinesDetailsController>();
  @override
  void initState() {
    if (widget.product != null) {
      businessController.businessProductName.text = widget.product!.title ?? '';
      businessController.businessProductDescription.text =
          widget.product!.description ?? '';
      businessController.businessProductLink.text =
          widget.product!.productLink ?? '';
      businessController.productImages.assignAll(widget.product?.images
              ?.map((e) => ImageCard(image: e, networkImage: true)) ??
          []);
      businessController.productEnquiry.value =
          widget.product!.enquiry ?? false;
    }
    super.initState();
  }

  @override
  void dispose() {
    businessController.productImages.value = [];
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final businessController = Get.find<BusinesDetailsController>();
    return GestureDetector(
      onTap: () {
        FocusScopeNode focusScope = FocusScope.of(context);
        if (!focusScope.hasPrimaryFocus) {
          focusScope.unfocus();
        }
      },
      child: Scaffold(
        body: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Form(
                key: businessController.productFormKey,
                child: Column(
                  children: [
                    kHeight10,
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            GoRouter.of(context).pop();
                          },
                          child: CircleAvatar(
                            backgroundColor:
                                Theme.of(context).colorScheme.onPrimary,
                            child: Icon(
                              Icons.arrow_back_ios_new,
                              size: 15.sp,
                              color: Theme.of(context).scaffoldBackgroundColor,
                            ),
                          ),
                        ),
                        kWidth10,
                        Text(
                            widget.product?.id == null
                                ? 'Add Product'
                                : 'Update Product',
                            style: Theme.of(context).textTheme.displayMedium)
                      ],
                    ),
                    kHeight10,
                    Stack(
                      children: [
                        Obx(() => Container(
                            decoration: BoxDecoration(
                                border: Border.all(
                                    color: businessController
                                                .productImages.isEmpty &&
                                            businessController
                                                .showImageError.value
                                        ? kred
                                        : businessController
                                                .productImages.isEmpty
                                            ? kGreyNormal.withOpacity(0.4)
                                            : knill),
                                borderRadius: BorderRadius.circular(20)),
                            height: 200.dm,
                            width: double.infinity,
                            child: businessController.productImages.isEmpty
                                ? Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      IconButton(
                                          splashRadius: 1,
                                          splashColor: knill,
                                          onPressed: () {
                                            chooseImageProduct(
                                                context, businessController);
                                          },
                                          icon: const Icon(
                                            Icons.add_a_photo_outlined,
                                            color: kneon,
                                          )),
                                      Text(
                                        'Add Product Images',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall,
                                      )
                                    ],
                                  )
                                : Stack(children: [
                                    SizedBox(
                                      height: 200.dm,
                                      width: double.infinity,
                                      child: ListView.separated(
                                        shrinkWrap: true,
                                        itemCount: businessController
                                            .productImages.length,
                                        scrollDirection: Axis.horizontal,
                                        itemBuilder: (context, index) {
                                          final data = businessController
                                              .productImages.reversed
                                              .toList()[index];
                                          return InkWell(
                                            onTap: () {
                                              GoRouter.of(context).pushNamed(
                                                  Routes.slidablePhotoGallery,
                                                  extra: {
                                                    'images': [data.image!],
                                                    'initial': index,
                                                    'memory': data.networkImage
                                                        ? false
                                                        : true,
                                                  });
                                            },
                                            child: Stack(
                                              children: [
                                                SizedBox(
                                                  width: 250.dm,
                                                  height: 200.dm,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        kBorderRadius15,
                                                    child: data.networkImage
                                                        ? NetworkImageWithLoader(
                                                            data.image ?? '')
                                                        : Image.memory(
                                                            base64.decode(
                                                              data.image ?? '',
                                                            ),
                                                            fit: BoxFit.cover,
                                                          ),
                                                  ),
                                                ),
                                                Positioned(
                                                  top: 10,
                                                  right: 20,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    child: ColoredBox(
                                                      color: kneon,
                                                      child: IconButton(
                                                        onPressed: () {
                                                          showCustomConfirmationDialogue(
                                                            context: context,
                                                            buttonText:
                                                                'Delete',
                                                            title:
                                                                'Delete Confirmation',
                                                            description:
                                                                'You want to delete this product image ?',
                                                            onTap: () {
                                                              if (widget.product !=
                                                                      null &&
                                                                  businessController
                                                                          .productImages
                                                                          .length ==
                                                                      1) {
                                                                showCustomToast(
                                                                    message:
                                                                        'Atleast one product image should be there',
                                                                    backgroundColor:
                                                                        kred);
                                                                return;
                                                              }
                                                              businessController
                                                                  .productImages
                                                                  .removeWhere((e) =>
                                                                      e.image ==
                                                                          data
                                                                              .image &&
                                                                      e.networkImage ==
                                                                          data.networkImage);
                                                              setState(() {});
                                                            },
                                                          );
                                                        },
                                                        icon: const Icon(
                                                            size: 30,
                                                            color: kwhite,
                                                            Icons.delete),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                        separatorBuilder: (context, index) {
                                          return kWidth10;
                                        },
                                      ),
                                    ),
                                  ]))),
                        Positioned(
                          bottom: 10,
                          right: 10,
                          child: GestureDetector(
                            onTap: () =>
                                chooseImageProduct(context, businessController),
                            child: const CircleAvatar(
                              backgroundColor: kneon,
                              child: Icon(
                                Icons.add,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    adjustHieght(khieght * .02),
                    CustomTextFormField(
                      validate: Validate.notNull,
                      labelText: 'Name',
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      controller: businessController.businessProductName,
                      inputType: TextInputType.name,
                      textCapitalization: TextCapitalization.sentences,
                      maxlegth: 50,
                    ),
                    kHeight10,
                    CustomTextFormField(
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      labelText: 'Product Prolio link',
                      controller: businessController.businessProductLink,
                      inputType: TextInputType.url,
                      maxlegth: 50,
                      validate: Validate.ifValidWebsite,
                    ),
                    kHeight10,
                    CustomTextFormField(
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      validate: Validate.notNull,
                      labelText: 'Description',
                      maxLines: 5,
                      controller: businessController.businessProductDescription,
                      inputType: TextInputType.name,
                      textCapitalization: TextCapitalization.sentences,
                      maxlegth: 500,
                    ),
                    adjustHieght(khieght * .02),
                    Container(
                      height: 50,
                      padding: const EdgeInsets.only(left: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: kGreyNormal.withOpacity(0.4)),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Enable Enquiry',
                              style: Theme.of(context).textTheme.displaySmall),
                          Obx(
                            () => Switch(
                              value: businessController.productEnquiry.value,
                              onChanged: (value) {
                                businessController.enquiryValueChange();
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    adjustHieght(khieght * .03),
                    Obx(
                      () => businessController.productsLoading.value
                          ? const LoadingAnimation()
                          : EventButton(
                              textColr: kwhite,
                              showGradiant: false,
                              text: widget.product?.id == null
                                  ? 'Add Product'
                                  : 'Update',
                              onTap: () {
                                {
                                  // if (businessController
                                  //         .productImages.isEmpty ||
                                  //     businessController
                                  //         .businessProductName.text.isEmpty ||
                                  //     businessController
                                  //         .businessProductDescription
                                  //         .text
                                  //         .isEmpty) {
                                  //   showCustomToast(
                                  //       message: businessController
                                  //               .productImages.isEmpty
                                  //           ? 'Add atleast one Product Image'
                                  //           : businessController
                                  //                   .businessProductName
                                  //                   .text
                                  //                   .isEmpty
                                  //               ? 'Add Product Title'
                                  //               : 'Add Product Description',
                                  //       backgroundColor: kred);
                                  //   return;
                                  // }

                                  if (widget.product?.id == null) {
                                    businessController.productAdding(context);
                                  } else {
                                    businessController.productUpdating(
                                        context: context,
                                        productIndex: widget.selctedIndex ?? 0);
                                  }
                                }
                              },
                            ),
                    ),
                    adjustHieght(khieght * .04),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<dynamic> chooseImageProduct(
      BuildContext context, BusinesDetailsController businessController) {
    return cameraAndGalleryPickImage(
        tittle: 'Choose product image',
        context: context,
        onPressCam: () async {
          final img = await ImagePickerClass.getImage(camera: true);
          if (img != null) {
            businessController.productImages
                .add(ImageCard(image: img.base64 ?? ''));
            setState(() {});
          }
        },
        onPressGallery: () async {
          final img = await ImagePickerClass.getImage(camera: false);
          if (img != null) {
            businessController.productImages
                .add(ImageCard(image: img.base64 ?? ''));
            setState(() {});
          }
        });
  }
}
