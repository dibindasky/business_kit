import 'package:bizkit/module/biz_card/application/controller/connections/connections_controller.dart';
import 'package:bizkit/module/biz_card/application/controller/contacts/contacts_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardAndConnectionsTabBar extends StatelessWidget {
  const CardAndConnectionsTabBar({
    super.key,
    required this.tabController,
  });

  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    return TabBar(
      onTap: (value) {
        if (value == 1) {
          Get.find<ContactsController>().getConnections();
        }
      },
      overlayColor: WidgetStateColor.transparent,
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      dividerColor: kGrayLight,
      controller: tabController,
      indicatorColor: Theme.of(context).colorScheme.primary,
      labelColor: Theme.of(context).colorScheme.primary,
      tabs: [
        Tab(
          child: Text(
            'Connections',
            style: Theme.of(context).textTheme.displaySmall,
          ),
        ),
        Tab(
          child: Text(
            'Contacts',
            style: Theme.of(context).textTheme.displaySmall,
          ),
        ),
        Tab(
          // child: Badge(
          // offset: const Offset(10, -3),
          // label:
          //  Obx(() =>
          //  Text(
          //   '${connectionsController.filterdConnectionRequest.length}',
          //   style: const TextStyle(color: kblack),
          // ),
          // ),
          // isLabelVisible: true,
          // backgroundColor: kneon,
          // textColor: kblack,
          child: Text(
            'Connection Requests',
            style: Theme.of(context).textTheme.displaySmall,
          ),
          // ),
        ),
        Tab(
          child: Text(
            'Received Cards',
            style: Theme.of(context).textTheme.displaySmall,
          ),
        ),
        Tab(
          child: Text(
            'Shared Cards',
            style: Theme.of(context).textTheme.displaySmall,
          ),
        ),
      ],
    );
  }
}
