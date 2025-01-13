import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/biz_card/application/controller/connections/connections_controller.dart';
import 'package:bizkit/module/biz_card/domain/model/connections/my_connections_responce/card.dart'
    as cards;
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class CardsbasedOnUserConnection extends StatelessWidget {
  const CardsbasedOnUserConnection({super.key, this.card});

  final List<cards.Card>? card;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.8,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          adjustHieght(5.h),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Cards',
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(fontSize: 14.sp)),
                GestureDetector(
                  onTap: () {
                    GoRouter.of(context).pop();
                  },
                  child: const CircleAvatar(
                    radius: 18,
                    backgroundColor: kblack,
                    child: Icon(
                      Icons.close,
                      color: kwhite,
                      size: 17,
                    ),
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Divider(
              color: kGreyNormal.withOpacity(0.3),
              thickness: 1,
            ),
          ),
          ...List.generate(
            (card?.length ?? 0),
            (index) => Card(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              elevation: 1,
              child: ListTile(
                onTap: () {
                  final id = card?.map((e) => e.toCard ?? '').toList();
                  Map<String, String> map = id != null
                      ? {
                          'myCard': 'false',
                          'cardId': id[index],
                          'fromPreview': 'false'
                        }
                      : <String, String>{};
                  Get.find<ConnectionsController>().getConnectionCardDetail(
                      uid: card?.first.toUser ?? '',
                      cardId: id?[index] ?? '',
                      refresh: true);

                  GoRouter.of(context)
                      .pushNamed(Routes.cardDetailView, pathParameters: map);
                  GoRouter.of(context).pop(context);
                },
                leading: CircleAvatar(
                  radius: 18,
                  backgroundColor: kblack,
                  child: ClipOval(
                    child: card?[index].imageUrl != null
                        ? NetworkImageWithLoader(
                            card?[index].imageUrl ?? '',
                            errorWidget: Image.asset(
                              userProfileDummy,
                              height: 30,
                              fit: BoxFit.cover,
                            ),
                          )
                        : const CircleAvatar(
                            // radius: 33,
                            backgroundColor: kblack,
                            child: Image(
                              image: AssetImage(
                                userProfileDummy,
                              ),
                              height: 30,
                              fit: BoxFit.cover,
                            ),
                          ),
                  ),
                ),
                title: Text(
                  card?[index].name ?? '',
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                subtitle: Text(
                  card?[index].businessDesignation ?? '',
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium
                      ?.copyWith(fontSize: 10),
                ),
              ),
            ),
          ),
          adjustHieght(10.h),
        ],
      ),
    );
  }
}
