import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/biz_card/application/controller/connections/connections_controller.dart';
import 'package:bizkit/module/biz_card/application/presentation/screens/card_and_connection_tab.dart/widgets/multiple_cards_list_dialog.dart';
import 'package:bizkit/module/biz_card/domain/model/connections/unfollow_connection_model/unfollow_connection_model.dart';
import 'package:bizkit/module/module_manager/application/controller/internet_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/extensions/string/string_extensions.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
import 'package:bizkit/utils/show_dialogue/dailog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class ConnectionsTab extends StatelessWidget {
  const ConnectionsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final connectionsController = Get.find<ConnectionsController>();
    final internetConnectinController =
        Get.find<InternetConnectionController>();

    WidgetsBinding.instance.addPostFrameCallback(
        (timeStamp) => connectionsController.searchConnections());
    return Scaffold(
      body: Obx(
        () {
          if (connectionsController.searchConnectionsLoading.value) {
            return const Center(
                child: CircularProgressIndicator(
              strokeWidth: 3,
            ));
          } else if (connectionsController.connectionsSearchList.isEmpty) {
            return ErrorRefreshIndicator(
              onRefresh: () async {
                connectionsController.searchConnections(refresh: true);
                await Future.delayed(const Duration(seconds: 2));
              },
              errorMessage: 'No bizcard connections!',
              image: emptyNodata2,
            );
          } else {
            return RefreshIndicator(
              onRefresh: () async {
                connectionsController.searchConnections(refresh: true);
                await Future.delayed(const Duration(seconds: 2));
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                controller: connectionsController.myConnectionScrollController,
                child: Column(
                  children: [
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount:
                          connectionsController.connectionsSearchList.length +
                              (connectionsController.myConnectionLoadMore.value
                                  ? 1
                                  : 0),
                      itemBuilder: (context, index) {
                        // Show loading indicator at the end of the list
                        if (index ==
                                connectionsController
                                    .connectionsSearchList.length &&
                            connectionsController.myConnectionLoadMore.value) {
                          return const Center(
                              child: CircularProgressIndicator());
                        }

                        // Render connection cards
                        return Card(
                          elevation: 0,
                          child: ListTile(
                            contentPadding:
                                const EdgeInsets.symmetric(horizontal: -10),
                            onTap: () {
                              final currentConnection =
                                  connectionsController.myConnections[index];
                              // print(currentConnection.cards?.length.toString());
                              if ((currentConnection.cards?.length ?? 0) > 1) {
                                // Show dialog for multiple cards
                                showModalBottomSheet(
                                  context: context,
                                  showDragHandle: true,
                                  enableDrag: true,
                                  isDismissible: true,
                                  isScrollControlled: true,
                                  constraints: BoxConstraints(
                                    maxHeight: khieght * 0.5,
                                  ),
                                  builder: (context) =>
                                      CardsbasedOnUserConnection(
                                    card: currentConnection.cards,
                                  ),
                                );
                              } else {
                                // Navigate directly to card details
                                final id = currentConnection.cards
                                    ?.map((e) => e.toCard)
                                    .toList();
                                Map<String, String> map = id != null
                                    ? {
                                        'myCard': 'false',
                                        'cardId': id.first ?? '',
                                        'fromPreview': 'false'
                                      }
                                    : <String, String>{};

                                Get.find<ConnectionsController>()
                                    .getConnectionCardDetail(
                                  uid: currentConnection.toUser ?? '',
                                  cardId: id?.first ?? '',
                                  refresh: true,
                                );
                                GoRouter.of(context).pushNamed(
                                  Routes.cardDetailView,
                                  pathParameters: map,
                                );
                              }
                            },
                            leading: connectionsController
                                        .connectionsSearchList[index]
                                        .cards
                                        ?.isNotEmpty ==
                                    true
                                ? Padding(
                                    padding: const EdgeInsets.only(left: 15),
                                    child: CircleAvatar(
                                        backgroundColor:
                                            kGreyNormal.withOpacity(0.3),
                                        child: Padding(
                                          padding: const EdgeInsets.all(1.0),
                                          child: NetworkImageWithLoader(
                                            connectionsController
                                                    .connectionsSearchList[
                                                        index]
                                                    .cards!
                                                    .first
                                                    .imageUrl ??
                                                '',
                                            radius: 50,
                                            errorWidget: CircleAvatar(
                                              backgroundColor: kblack,
                                              child: Text(
                                                (connectionsController
                                                            .connectionsSearchList[
                                                                index]
                                                            .username ??
                                                        'N/A')
                                                    .getFirstTwoCharInUpperCase(),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyLarge
                                                    ?.copyWith(color: kwhite),
                                              ),
                                            ),
                                          ),
                                        )),
                                  )
                                : CircleAvatar(
                                    backgroundColor: kblack,
                                    child: Text(
                                      (connectionsController
                                                  .connectionsSearchList[index]
                                                  .username ??
                                              '')
                                          .getFirstTwoCharInUpperCase(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(color: kwhite),
                                    ),
                                  ),
                            title: Text(
                              connectionsController
                                      .connectionsSearchList[index].username ??
                                  'N/A',
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .displayMedium
                                  ?.copyWith(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400),
                            ),
                            subtitle: Text(
                              // Check if the cards list exists and is not empty
                              (connectionsController
                                              .connectionsSearchList[index]
                                              .cards !=
                                          null &&
                                      connectionsController
                                          .connectionsSearchList[index]
                                          .cards!
                                          .isNotEmpty)
                                  ? connectionsController
                                          .connectionsSearchList[index]
                                          .cards!
                                          .first
                                          .companyName ??
                                      'Company Name'
                                  : 'No Company Name',
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(fontSize: 11),
                            ),
                            trailing: Obx(() => SizedBox(
                                  // color: Colors.amber,
                                  width: 50,
                                  child: connectionsController
                                          .unFollowLoadingList
                                          .contains(connectionsController
                                              .connectionsSearchList[index]
                                              .toUser)
                                      ? const Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 10),
                                          child: LoadingAnimation(
                                            width: 20,
                                          ),
                                        )
                                      : PopupMenuButton(
                                          enabled: internetConnectinController
                                              .isConnectedToInternet.value,
                                          itemBuilder: (context) {
                                            return [
                                              PopupMenuItem(
                                                onTap: () {
                                                  showConfirmationDialog(
                                                    title:
                                                        'Unfollow Confirmation',
                                                    context,
                                                    actionButton: 'Unfollow',
                                                    heading:
                                                        'Are you sure want to unfollow?',
                                                    onPressed: () {
                                                      connectionsController.unfollowRequest(
                                                          toUserId:
                                                              connectionsController
                                                                  .connectionsSearchList[
                                                                      index]
                                                                  .toUser,
                                                          context: context,
                                                          unfollowRequest: UnfollowConnectionModel(
                                                              connectionId:
                                                                  connectionsController
                                                                      .connectionsSearchList[
                                                                          index]
                                                                      .cards!
                                                                      .first
                                                                      .connectionId));
                                                    },
                                                  );
                                                },
                                                child: Text(
                                                  'Unfollow',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .displaySmall
                                                      ?.copyWith(color: kred),
                                                ),
                                              )
                                            ];
                                          },
                                        ),
                                )),
                          ),
                        );
                      },
                    ),
                    kHeight50,
                    kHeight50,
                    kHeight50,
                  ],
                ),
              ),
            );
          }
        },
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 50),
        child: FadeInRight(
          animate: true,
          child: FloatingActionButton(
            shape: const CircleBorder(),
            onPressed: () {
              connectionsController.connectionSearchShowClose.value = false;
              connectionsController.searchBizkitUsers();
              GoRouter.of(context).pushNamed(Routes.addConnection);
              connectionsController.searchBizkitUsersController.text = '';
            },
            child: const Icon(Icons.add),
          ),
        ),
      ),
    );
  }
}
