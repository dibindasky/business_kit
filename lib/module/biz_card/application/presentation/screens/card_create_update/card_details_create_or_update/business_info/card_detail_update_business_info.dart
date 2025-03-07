import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/biz_card/application/controller/card/business_details.dart';
import 'package:bizkit/module/biz_card/application/controller/card/create_controller.dart';
import 'package:bizkit/module/biz_card/application/presentation/screens/card_create_update/card_details_create_or_update/personal_info/card_detail_update_personal_info.dart';
import 'package:bizkit/module/biz_card/application/presentation/screens/card_create_update/widgets/card_detail_update_button_container.dart';
import 'package:bizkit/module/biz_card/application/presentation/screens/card_create_update/widgets/skip_or_continue_button.dart';
import 'package:bizkit/module/biz_card/domain/model/cards/card_detail_model/branch_office.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/debouncer/debouncer.dart';
import 'package:bizkit/utils/formating/text_input_formating.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/show_dialogue/confirmation_dialog.dart';
import 'package:bizkit/utils/text_field/auto_fill_text_field.dart';
import 'package:bizkit/utils/text_field/textform_field.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:bizkit/utils/widgets/image_or_text_preview_under_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class CardUpdateBusinesstDetails extends StatelessWidget {
  CardUpdateBusinesstDetails({super.key});

  final Debouncer debouncer = Debouncer(milliseconds: 300);
  final GlobalKey<FormState> businessFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> businessDataPhoneNumber = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final businessController = Get.find<BusinesDetailsController>();
    final cardController = Get.find<CardController>();
    return GestureDetector(
      onTap: () {
        FocusScopeNode focusScope = FocusScope.of(context);
        if (!focusScope.hasPrimaryFocus) {
          focusScope.unfocus();
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Form(
          key: businessFormKey,
          child: ListView(
            children: [
              kHeight20,
              // Business category mail id
              AutocompleteTextField(
                doAutoFill: false,
                // validate: Validate.notNull,
                label: 'Business Category',
                inputType: TextInputType.emailAddress,
                controller: businessController.businessCategory,
                autocompleteItems: const [],
              ),
              kHeight5,
              // Business name
              CustomTextFormField(
                  labelText: 'Business Name',
                  // validate: Validate.notNull,
                  textCapitalization: TextCapitalization.words,
                  controller: businessController.businessName),
              kHeight5,
              // company name
              AutocompleteTextField(
                // validate: Validate.notNull,
                showDropdown: true,
                autocompleteItems: const [],
                onChanged: (value) {},
                onDropDownSelection: (value) {},
                label: 'Company Name',
                textCapitalization: TextCapitalization.words,
                controller: businessController.commpanyName,
              ),
              kHeight5,
              // designation
              AutocompleteTextField(
                label: 'Designation',
                doAutoFill: false,
                validate: Validate.notNull,
                maxLength: 30,
                controller: businessController.companyDesignation,
                autocompleteItems: const [],
                autoValidateMode: AutovalidateMode.onUserInteraction,
              ),
              kHeight5,
              // compnay mail
              AutocompleteTextField(
                inputType: TextInputType.emailAddress,
                label: 'Company Mail',
                validate: Validate.ifValidEmail,
                autoValidateMode: AutovalidateMode.onUserInteraction,
                doAutoFill: false,
                controller: businessController.companyEmail,
                autocompleteItems: const [],
              ),

              // Company Number
              Form(
                key: businessDataPhoneNumber,
                child: GetBuilder<BusinesDetailsController>(
                    id: 'businessPhoneNumber',
                    builder: (controller) => ImageOrTextPreviewUnderWidget(
                          removeItem: (index) {
                            showCustomConfirmationDialogue(
                              context: context,
                              onTap: () {
                                businessController
                                    .deleteBusinessPhoneNumber(index);
                              },
                              buttonText: 'Delete',
                              title: 'Delete Confirmation',
                              description:
                                  'Are you sure you want to delete this Business number ?',
                            );
                          },
                          listString: businessController.businessPhoneNumbers,
                          child: AutocompleteTextField(
                            suffixIcon: InkWell(
                                onTap: () {
                                  if (businessDataPhoneNumber.currentState!
                                          .validate() &&
                                      businessController
                                          .companyNumber.text.isNotEmpty) {
                                    FocusScopeNode().unfocus();
                                    businessController.addBusinessPhoneNumber(
                                        context,
                                        businessController.companyNumber.text);
                                  }
                                },
                                child: const Icon(Icons.add)),
                            maxLength: 11,
                            validate: Validate.mobOrLandline,
                            autoValidateMode:
                                AutovalidateMode.onUserInteraction,
                            inputType: TextInputType.phone,
                            label: 'Company Number',
                            doAutoFill: false,
                            controller: businessController.companyNumber,
                            autocompleteItems: const [],
                          ),
                        )),
              ),
              // website link business
              AutocompleteTextField(
                inputType: TextInputType.url,
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validate: Validate.ifValidWebsite,
                label: 'Company Website link',
                doAutoFill: false,
                controller: businessController.companyWebsiteLink,
                autocompleteItems: const [],
              ),
              kHeight5,
              // company story
              CustomTextFormField(
                validate: Validate.none,
                textCapitalization: TextCapitalization.words,
                labelText: 'Company Story',
                maxlegth: 500,
                hintText: 'Enter my story (Max 500 Characters)',
                maxLines: 5,
                controller: businessController.companyStoryController,
              ),
              kHeight10,
              // Business Achivements
              Obx(
                () => ImageOrTextPreviewUnderWidget(
                  ontap: () async {
                    await GoRouter.of(context)
                        .pushNamed(Routes.cardAchivementCreateUpdate, extra: {
                      'fromBusiness': true,
                    }).then((_) {
                      FocusManager.instance.primaryFocus?.unfocus();
                    });
                  },
                  onItemTap: (value, index) {
                    GoRouter.of(context)
                        .pushNamed(Routes.cardAchivementCreateUpdate, extra: {
                      'fromBusiness': true,
                      'achivement': cardController.bizcardDetail.value
                          .businessDetails?.businessAchievements?[index]
                    });
                  },
                  removeItem: (index) {
                    showCustomConfirmationDialogue(
                      context: context,
                      buttonText: 'Delete',
                      title: 'Delete Confirmation',
                      description:
                          'Are you sure you want to delete this business achievement ?',
                      onTap: () {
                        businessController.achievementDeleting(
                            fromInner: false, index: index, context: context);
                      },
                    );
                  },
                  list: cardController.bizcardDetail.value.businessDetails
                          ?.businessAchievements
                          ?.map((e) => (e.images?.isEmpty) ?? true
                              ? ''
                              : e.images?[0] ?? '')
                          .toList() ??
                      [],
                  child: const CardDetailEditingButtonContainer(
                      text: 'Company Achievements'),
                ),
              ),
              kHeight20,
              // social media handles
              Obx(() => ImageOrTextPreviewUnderWidget(
                    onItemTap: (value, index) {
                      final data = cardController.bizcardDetail.value
                          .businessDetails?.businessSocialMedia?[index];
                      showDailoges(context,
                          heading: 'Social Media',
                          tittle: "Name : ${data?.label ?? ''}",
                          desc: 'Link : ${data?.link ?? ''}');
                    },
                    listString: cardController.bizcardDetail.value
                            .businessDetails?.businessSocialMedia
                            ?.map((e) => e.label ?? '')
                            .toList() ??
                        [],
                    removeItem: (index) {
                      showCustomConfirmationDialogue(
                        context: context,
                        buttonText: 'Delete',
                        title: 'Delete Confirmation',
                        description:
                            'Are you sure you want to delete this social media link ?',
                        onTap: () {
                          businessController.socialMediaDelete(
                              fromInner: false, index: index, context: context);
                        },
                      );
                    },
                    ontap: () {
                      FocusManager.instance.primaryFocus?.unfocus();
                      GoRouter.of(context).pushNamed(
                          Routes.cardSocialMediaCreateUpdate,
                          extra: {'fromBusiness': true});
                    },
                    child: const CardDetailEditingButtonContainer(
                        text: 'Company Social Media Handles'),
                  )),
              kHeight10,
              // Company branch adding section
              Obx(
                () => ImageOrTextPreviewUnderWidget(
                  ontap: () {
                    businessController.branchDataClear();
                    showBranchDialoge(context, null, null);
                  },
                  removeItem: (index) {
                    showCustomConfirmationDialogue(
                      context: context,
                      buttonText: 'Delete',
                      title: 'Delete Confirmation',
                      description:
                          'Are you sure you want to delete this branch office ?',
                      onTap: () {
                        businessController.branchDelete(
                            frominner: false, index: index, context: context);
                      },
                    );
                  },
                  onItemTap: (value, index) {
                    final BranchOffice? data = cardController.bizcardDetail
                        .value.businessDetails?.branchOffices?[index];
                    businessController.businessBranchOfficesAddress.text =
                        data?.branchAddress ?? '';
                    businessController.businessBranchOfficeName.text =
                        data?.branchLocation ?? '';
                    businessController.branchOfficePhoneNumbers.value =
                        data?.branchContactNumber ?? <String>[];
                    businessController.businessBranchOfficesPersonName.text =
                        data?.branchContactPerson ?? '';
                    showBranchDialoge(
                        context,
                        cardController
                            .bizcardDetail.value.businessDetails?.branchOffices
                            ?.firstWhere(
                                (element) => element.branchAddress == value)
                            .id,
                        index);
                  },
                  listString: cardController
                          .bizcardDetail.value.businessDetails?.branchOffices
                          ?.map((e) => e.branchAddress ?? '')
                          .toList() ??
                      [],
                  child: const CardDetailEditingButtonContainer(
                    text: 'Branch Offices',
                  ),
                ),
              ),
              kHeight10,
              // continue button
              Obx(
                () => businessController.isLoading.value
                    ? const LoadingAnimation()
                    : SkipOrContinueButtons(
                        continueText: 'Update',
                        onTap: () {
                          if (businessFormKey.currentState!.validate()) {
                            businessController.bussinessDetailsInitail(
                                context: context);
                          }
                        },
                      ),
              ),
              kHeight30
            ],
          ),
        ),
      ),
    );
  }
}

// branch office Dialoge box
showBranchDialoge(context, String? id, int? index) {
  final GlobalKey<FormState> branchOfficePhoneNumber = GlobalKey();
  showDialog(
    context: context,
    builder: (context) {
      final businessController = Get.find<BusinesDetailsController>();
      return Dialog(
        child: ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(20)),
          child: ColoredBox(
            color: Theme.of(context).scaffoldBackgroundColor,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Form(
                  key: businessController.branchFormKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                                '${id != null ? 'Update' : 'Enter'} Branch Office Details',
                                style:
                                    Theme.of(context).textTheme.displayMedium),
                          ),
                          InkWell(
                            onTap: () {
                              GoRouter.of(context).pop();
                            },
                            child: const CircleAvatar(
                              backgroundColor: kblack,
                              radius: 15,
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Icon(
                                  Icons.close,
                                  color: kwhite,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      kHeight10,
                      CustomTextFormField(
                          labelText: 'Branch Name',
                          validate: Validate.notNull,
                          autoValidateMode: AutovalidateMode.onUserInteraction,
                          textCapitalization: TextCapitalization.words,
                          inputFormatters: [AlphabeticInputFormatter()],
                          controller:
                              businessController.businessBranchOfficeName),
                      kHeight10,
                      CustomTextFormField(
                          validate: Validate.notNull,
                          autoValidateMode: AutovalidateMode.onUserInteraction,
                          labelText: 'Branch Address',
                          maxLines: 4,
                          maxlegth: 250,
                          textCapitalization: TextCapitalization.words,
                          controller:
                              businessController.businessBranchOfficesAddress),
                      kHeight10,
                      CustomTextFormField(
                          inputFormatters: [AlphabeticInputFormatter()],
                          labelText: 'Contact Person',
                          textCapitalization: TextCapitalization.words,
                          controller: businessController
                              .businessBranchOfficesPersonName),
                      kHeight10,
                      Form(
                        key: branchOfficePhoneNumber,
                        child: GetBuilder<BusinesDetailsController>(
                          id: 'branchPhoneNumber',
                          builder: (controller) =>
                              ImageOrTextPreviewUnderWidget(
                            // deleteItemLoadingIndex: 1,
                            listString: controller.branchOfficePhoneNumbers,
                            removeItem: (index) {
                              showCustomConfirmationDialogue(
                                context: context,
                                onTap: () {
                                  controller.deleteBranchPhoneNumber(index);
                                },
                                buttonText: 'Delete',
                                title: 'Delete Confirmation',
                                description:
                                    'Are you sure you want to delete this phone number ?',
                              );
                            },
                            child: AutocompleteTextField(
                              validate: Validate.ifValidnumber,
                              autoValidateMode:
                                  AutovalidateMode.onUserInteraction,
                              suffixIcon: InkWell(
                                  onTap: () {
                                    if (branchOfficePhoneNumber.currentState!
                                            .validate() &&
                                        controller
                                            .businessBranchOfficesPersonNumber
                                            .text
                                            .isNotEmpty) {
                                      FocusScopeNode().unfocus();
                                      controller.addBranchPhoneNumber(controller
                                          .businessBranchOfficesPersonNumber
                                          .text);
                                    }
                                  },
                                  child: const Icon(Icons.add)),
                              maxLength: 10,
                              label: 'Phone Number',
                              controller:
                                  controller.businessBranchOfficesPersonNumber,
                              inputType: TextInputType.phone,
                            ),
                          ),
                        ),
                      ),
                      kHeight10,
                      Obx(
                        () => businessController.branchLoading.value
                            ? const LoadingAnimation()
                            : EventButton(
                                text: id != null ? 'Update' : 'Add',
                                onTap: () {
                                  if (businessController
                                      .branchFormKey.currentState!
                                      .validate()) {
                                    FocusScopeNode().unfocus();
                                    id == null
                                        ? businessController.branchAdding(
                                            context: context)
                                        : businessController.branchUpdate(
                                            context: context,
                                            index: index ?? 0);
                                  }
                                },
                              ),
                      )
                    ],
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
