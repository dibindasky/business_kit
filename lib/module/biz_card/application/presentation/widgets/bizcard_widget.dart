import 'dart:convert';
import 'dart:typed_data';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/biz_card/application/controller/card/create_controller.dart';
import 'package:bizkit/module/biz_card/application/controller/level_sharing/level_sharing_controller.dart';
import 'package:bizkit/module/biz_card/domain/model/level_sharing/individual_shared_fields_query_params_model/individual_shared_fields_query_params_model.dart';
import 'package:bizkit/module/module_manager/application/controller/access/access_controller.dart';
import 'package:bizkit/module/module_manager/application/controller/internet_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:flip_card/flip_card.dart';
import 'package:flip_card/flip_card_controller.dart';
import 'package:iconsax/iconsax.dart';

class BizcardWidget extends StatefulWidget {
  final String? personImage;
  final String? qrScanner;
  final String? name;
  final String? bizcardId;
  final String? designation;
  final VoidCallback? onTap;
  final double width, height;
  final bool createCard;
  final int? completeLevel;
  final bool? isDefault;

  const BizcardWidget({
    super.key,
    this.designation,
    this.name,
    this.personImage,
    this.qrScanner,
    this.onTap,
    this.bizcardId,
    required this.width,
    required this.height,
    this.completeLevel,
    this.isDefault,
    this.createCard = false,
  });

  @override
  State<BizcardWidget> createState() => _BizcardWidgetState();
}

class _BizcardWidgetState extends State<BizcardWidget> {
  late final FlipCardController _flipCardController;
  late final LevelSharingController levelSharingController;
  late final AccessController accessController;
  late final InternetConnectionController internetConnectinController;
  Uint8List? _decodedQrImage;
  Image? _qrImage;

  @override
  void initState() {
    super.initState();
    _flipCardController = FlipCardController();
    levelSharingController = Get.find<LevelSharingController>();
    accessController = Get.find<AccessController>();
    internetConnectinController = Get.find<InternetConnectionController>();
    _initializeQrImage();
  }

  void _initializeQrImage() {
    if (widget.qrScanner != null && widget.qrScanner!.isNotEmpty) {
      try {
        _decodedQrImage = base64Decode(widget.qrScanner!);
        if (_decodedQrImage != null) {
          _qrImage = Image.memory(
            _decodedQrImage!,
            fit: BoxFit.cover,
            gaplessPlayback: true,
          );
        }
      } catch (e) {
        debugPrint('Invalid base64 string: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return FlipCard(
      controller: _flipCardController,
      onFlipDone: (v) {
        Get.find<CardController>().changeAutoScroll(v);
      },
      direction: FlipDirection.HORIZONTAL,
      flipOnTouch: false,
      front: _buildFrontCard(context),
      back: _buildBackCard(context),
    );
  }

  Widget _buildFrontCard(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          borderRadius: kBorderRadius25,
          image: const DecorationImage(
            image: AssetImage(bizcardBgImage),
            fit: BoxFit.cover,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade600,
              spreadRadius: 0,
              blurRadius: 2,
              offset: const Offset(1, 1),
            ),
            const BoxShadow(
              color: Colors.white,
              offset: Offset(-1, -1),
              blurRadius: 2,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: widget.isDefault == true
                  ? MainAxisAlignment.spaceAround
                  : widget.createCard == true
                      ? MainAxisAlignment.center
                      : MainAxisAlignment.spaceAround,
              children: [
                if (widget.isDefault == true)
                  ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(6)),
                    child: SizedBox(
                      height: 20,
                      width: 55,
                      child: ColoredBox(
                          color: kneon,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 2),
                            child: Center(
                              child: Text(
                                'Default',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(fontSize: 10),
                              ),
                            ),
                          )),
                    ),
                  ),
                if (widget.isDefault == false) kWidth10,
                Text(
                  'Business Card',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                widget.createCard
                    ? kempty
                    : GestureDetector(
                        onTap: () {
                          if (internetConnectinController
                              .isConnectedToInternet.value) {
                            GoRouter.of(context).pushNamed(
                              Routes.levelSharingSettings,
                              extra: {
                                "isCommonLevelSharing": false,
                                "bizcardId": widget.bizcardId,
                              },
                            );
                            levelSharingController.fetchIndividualSharedFields(
                                queryParameter:
                                    IndividualSharedFieldsQueryParamsModel(
                                        bizcardId: widget.bizcardId ?? ""));
                          } else {
                            showCustomToast(
                              message:
                                  'You must be online to access the level sharing section. Please check your internet connection.',
                              backgroundColor: kred,
                            );
                          }
                        },
                        child: const CircleAvatar(
                          radius: 15,
                          child: Icon(Iconsax.candle_2, size: 17),
                        ),
                      )
              ],
            ),
            adjustHieght(18.h),
            Stack(
              children: [
                if (!widget.createCard)
                  SizedBox(
                    width: 80.w,
                    height: 80.w,
                    child: CircularProgressIndicator(
                      value: (widget.completeLevel ?? 100) / 100,
                      strokeWidth: 5,
                      backgroundColor: kdarkOffWhite,
                      valueColor: AlwaysStoppedAnimation<Color>(
                          Theme.of(context).colorScheme.primary),
                    ),
                  ),
                Container(
                  width: 80.w,
                  height: 80.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: widget.createCard
                        ? Border.all(color: kneon, width: 2)
                        : null,
                    image: widget.createCard ||
                            (widget.personImage?.isNotEmpty ?? false)
                        ? const DecorationImage(
                            image: AssetImage(bizcardBgImage),
                            fit: BoxFit.cover,
                          )
                        : const DecorationImage(
                            image: AssetImage(userProfileDummy),
                            fit: BoxFit.cover,
                          ),
                  ),
                  child: widget.createCard
                      ? const Icon(Icons.add, color: kwhite)
                      : (widget.personImage?.isNotEmpty ?? false)
                          ? NetworkImageWithLoader(
                              widget.personImage!,
                              radius: 100,
                              errorWidget: const Icon(
                                Icons.person,
                                color: kwhite,
                                size: 30,
                              ),
                            )
                          : null,
                ),
              ],
            ),
            widget.createCard
                ? Column(
                    children: [
                      kHeight10,
                      Text(
                          (accessController.userRole.value == 'user')
                              ? 'Create a Business card'
                              : 'Request Organisation',
                          style: Theme.of(context).textTheme.bodyMedium),
                      kHeight10,
                      Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                              textAlign: TextAlign.center,
                              'Create a sharable Business Card to showcase your achievements, connect with others, and grow your network seamlessly.',
                              style: Theme.of(context).textTheme.bodySmall)),
                    ],
                  )
                : Column(
                    children: [
                      adjustHieght(5.h),
                      if (widget.completeLevel == 100)
                        kempty
                      else
                        Text(
                          '${widget.completeLevel ?? 0}%',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(fontSize: 8),
                        ),
                      adjustHieght(2.h),
                      Text(
                        widget.name ?? '',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      adjustHieght(4.h),
                      Text(
                        textAlign: TextAlign.center,
                        widget.designation ?? '',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      adjustHieght(10.h),
                      GestureDetector(
                        onTap: () {
                          _flipCardController.toggleCard();
                        },
                        child: _qrImage == null
                            ? null
                            : SizedBox(
                                height: 40.h,
                                child: _qrImage,
                              ),
                      )
                    ],
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackCard(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _flipCardController.toggleCard();
      },
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          borderRadius: kBorderRadius25,
          color: kwhite,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade600,
              spreadRadius: 0,
              blurRadius: 2,
              offset: const Offset(1, 1),
            ),
            const BoxShadow(
              color: Colors.white,
              offset: Offset(-1, -1),
              blurRadius: 2,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Center(
          child: _qrImage == null
              ? Text(
                  'QR Code Not Available',
                  style: Theme.of(context).textTheme.bodyMedium,
                )
              : Container(
                  width: widget.width * 0.8,
                  height: widget.width * 0.8,
                  decoration: BoxDecoration(
                    borderRadius: kBorderRadius25,
                    image: DecorationImage(
                      image: _qrImage!.image,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
