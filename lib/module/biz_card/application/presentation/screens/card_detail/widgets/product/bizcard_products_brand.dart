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
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          kHeight20,
          Text(
            'Products/Brands',
            style: Theme.of(context)
                .textTheme
                .displaySmall
                ?.copyWith(fontWeight: FontWeight.w100),
          ),
          kHeight5,
          _buildProductList(cardController, accessController, context),
        ],
      ),
    );
  }

  Widget _buildProductList(CardController cardController,
      AccessController accessController, BuildContext context) {
    return SizedBox(
      height: 90.h,
      child: Obx(() {
        if (cardController.isLoading.value) {
          return ShimmerLoader(
            seprator: kWidth10,
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            height: 100.h,
            width: 80.h,
          );
        }

        final products =
            cardController.bizcardDetail.value.businessDetails?.product ?? [];

        if (products.isEmpty) {
          return _buildEmptyProductView(context, accessController);
        }

        return SizedBox(
          height: 90.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount:
                products.length + (myCard && accessController.isUser() ? 1 : 0),
            separatorBuilder: (context, index) => kWidth10,
            itemBuilder: (context, index) {
              if (myCard && accessController.isUser() && index == 0) {
                return _buildAddProductButton(context);
              }

              final productIndex =
                  myCard && accessController.isUser() ? index - 1 : index;
              final product = products[productIndex];

              return _buildProductItem(context, product);
            },
          ),
        );
      }),
    );
  }

  Widget _buildEmptyProductView(
      BuildContext context, AccessController accessController) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        if (accessController.userRole.value == 'user' && myCard)
          _buildAddProductButton(context),
        kWidth10,
        Text(
          'Products not available.',
          style: Theme.of(context).textTheme.displaySmall,
        ),
      ],
    );
  }

  Widget _buildAddProductButton(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          GoRouter.of(context).pushNamed(Routes.cardUpdating, extra: 3),
      child: AspectRatio(
        aspectRatio: 0.9,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(color: kGreyNormal.withOpacity(0.5)),
            borderRadius: kBorderRadius10,
          ),
          child: Icon(Icons.add, color: kGreyNormal.withOpacity(0.5)),
        ),
      ),
    );
  }

  Widget _buildProductItem(BuildContext context, dynamic product) {
    return AspectRatio(
      aspectRatio: 0.9,
      child: GestureDetector(
        onTap: () => GoRouter.of(context).pushNamed(
          Routes.cardProductDetail,
          extra: product,
        ),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 5),
          decoration: BoxDecoration(
            borderRadius: kBorderRadius10,
            border: Border.all(color: kGrayLight, width: 0.3),
          ),
          child: NetworkImageWithLoader(
            product.images?.isEmpty ?? true ? '' : (product.images!.first),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
