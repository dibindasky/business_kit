import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/biz_card/application/controller/card/create_controller.dart';
import 'package:bizkit/module/module_manager/application/controller/access/access_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class BizCardProductsOrBrands extends StatelessWidget {
  final bool myCard;

  const BizCardProductsOrBrands({super.key, required this.myCard});

  @override
  Widget build(BuildContext context) {
    final cardController = Get.find<CardController>();
    final accessController = Get.find<AccessController>();
    return Padding(
      padding: const EdgeInsets.only(left: 30, right: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          kHeight20,
          Align(
            alignment: Alignment.centerLeft,
            child: Text('Products/Brands',
                style: Theme.of(context)
                    .textTheme
                    .displaySmall
                    ?.copyWith(fontWeight: FontWeight.w100)),
          ),
          kHeight5,
          SizedBox(
            height: 90.h,
            child: Obx(
              () {
                if (cardController.isLoading.value) {
                  return ShimmerLoader(
                      seprator: kWidth10,
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      height: 100.h,
                      width: 80.h);
                } else {
                  return (cardController.bizcardDetail.value.businessDetails
                              ?.product?.isEmpty ??
                          true)
                      ? Row(
                          mainAxisAlignment: (cardController.bizcardDetail.value
                                      .businessDetails?.product?.isEmpty ??
                                  true && myCard)
                              ? MainAxisAlignment.start
                              : MainAxisAlignment.center,
                          children: [
                            if (accessController.userRole.value == 'user' &&
                                myCard)
                              AspectRatio(
                                aspectRatio: 0.9,
                                child: GestureDetector(
                                  onTap: () {
                                    GoRouter.of(context).pushNamed(
                                        Routes.cardUpdating,
                                        extra: 3);
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 3, vertical: 10),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                          color: kGreyNormal.withOpacity(0.5)),
                                      borderRadius: kBorderRadius10,
                                    ),
                                    child: Icon(Icons.add,
                                        color: kGreyNormal.withOpacity(0.5)),
                                  ),
                                ),
                              ),
                            kWidth10,
                            Align(
                              alignment: Alignment.center,
                              child: Text('Products not available.',
                                  style:
                                      Theme.of(context).textTheme.displaySmall),
                            ),
                          ],
                        )
                      : ListView.separated(
                          separatorBuilder: (context, index) => kWidth10,
                          itemCount: (cardController.bizcardDetail.value
                                      .businessDetails?.product?.length ??
                                  0) +
                              ((Get.find<AccessController>().isUser() && myCard)
                                  ? 1
                                  : 0),
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            if (index == 0 && myCard) {
                              return GestureDetector(
                                onTap: () {
                                  GoRouter.of(context)
                                      .pushNamed(Routes.cardUpdating, extra: 3);
                                },
                                child: AspectRatio(
                                  aspectRatio: 0.9,
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 3, vertical: 6),
                                    decoration: BoxDecoration(
                                      borderRadius: kBorderRadius10,
                                      border: Border.all(
                                          color: kGreyNormal.withOpacity(0.4)),
                                    ),
                                    child: const Icon(
                                      Icons.add,
                                      color: kGreyNormal,
                                    ),
                                  ),
                                ),
                              );
                            }
                            // Shift index for accessing products
                            final adjustedIndex = myCard ? index - 1 : index;

                            // Ensure index is within bounds
                            if (adjustedIndex < 0 ||
                                adjustedIndex >=
                                    (cardController.bizcardDetail.value
                                            .businessDetails?.product?.length ??
                                        0)) {
                              return const SizedBox(); // Prevents index error
                            }

                            final product = cardController.bizcardDetail.value
                                .businessDetails!.product![adjustedIndex];

                            return AspectRatio(
                              aspectRatio: 0.9,
                              child: GestureDetector(
                                onTap: () {
                                  GoRouter.of(context).pushNamed(
                                    Routes.cardProductDetail,
                                    extra: product,
                                  );
                                },
                                child: Container(
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 5),
                                  decoration: BoxDecoration(
                                    borderRadius: kBorderRadius10,
                                    border: Border.all(
                                        color: kGrayLight, width: 0.3),
                                  ),
                                  child: NetworkImageWithLoader(
                                    product.images?.isEmpty ?? true
                                        ? ''
                                        : (product.images!.first),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
