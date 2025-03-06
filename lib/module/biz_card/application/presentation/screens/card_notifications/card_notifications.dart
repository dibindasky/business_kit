import 'package:bizkit/module/biz_card/application/controller/notifications/bizcard_notification_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/widgets/popup_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class ScreenCardNotification extends StatefulWidget {
  const ScreenCardNotification({super.key});

  @override
  State<ScreenCardNotification> createState() => _ScreenCardNotificationState();
}

class _ScreenCardNotificationState extends State<ScreenCardNotification> {
  late ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        // context
        //     .read<NotificationBloc>()
        //     .add(const NotificationEvent.getNotificationEvent());
      } else if (scrollController.position.pixels ==
          scrollController.position.minScrollExtent) {
        // context
        //     .read<NotificationBloc>()
        //     .add(const NotificationEvent.getNotification(isLoad: false));
      }
    });
    // context
    //     .read<NotificationBloc>()
    //     .add(const NotificationEvent.getNotification(isLoad: false));
  }

  @override
  Widget build(BuildContext context) {
    final notificationController = Get.find<BizcardNotificationController>();
    return PopScope(
      onPopInvoked: (didPop) {
        clearNotifications(notificationController);
        GoRouter.of(context).pop();
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              PopupBackButton(
                onTap: () {
                  clearNotifications(notificationController);
                  GoRouter.of(context).pop(context);
                },
                title: 'Notifications',
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      notificationController.bizcardNotifications.isEmpty
                          ? Column(
                              children: [
                                adjustHieght(40.h),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  child: SizedBox(
                                      child: Image.asset(emptyNotifications)),
                                ),
                                Text(
                                  'No notifications available\n at the moment',
                                  style: Theme.of(context).textTheme.titleSmall,
                                  textAlign: TextAlign.center,
                                )
                              ],
                            )
                          : Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20.w),
                              child: Obx(
                                () {
                                  return ListView.separated(
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    controller: scrollController,
                                    shrinkWrap: true,
                                    separatorBuilder: (context, index) {
                                      return adjustHieght(10);
                                    },
                                    itemCount: notificationController
                                        .bizcardNotifications.length,
                                    itemBuilder: (context, index) {
                                      return Dismissible(
                                        key: Key(notificationController
                                                .bizcardNotifications[index]
                                                .id ??
                                            ''),
                                        onDismissed: (direction) {
                                          notificationController
                                              .clearNotification([
                                            notificationController
                                                    .bizcardNotifications[index]
                                                    .id ??
                                                ''
                                          ]);
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10),
                                          decoration: BoxDecoration(
                                              color: kwhite,
                                              borderRadius:
                                                  BorderRadius.circular(10)),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              adjustHieght(20),
                                              Row(
                                                children: [
                                                  const CircleAvatar(
                                                    backgroundColor: kblue,
                                                    radius: 8,
                                                  ),
                                                  adjustWidth(10),
                                                  Expanded(
                                                    child: Text(
                                                      notificationController
                                                              .bizcardNotifications[
                                                                  index]
                                                              .title ??
                                                          "",
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .displaySmall
                                                          ?.copyWith(
                                                              fontSize: 13),
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              adjustHieght(10),
                                              Text(
                                                notificationController
                                                        .bizcardNotifications[
                                                            index]
                                                        .message ??
                                                    "",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall
                                                    ?.copyWith(fontSize: 12),
                                              ),
                                              adjustHieght(7.h),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        floatingActionButton:
            notificationController.bizcardNotifications.isNotEmpty
                ? FloatingActionButton(
                    backgroundColor: Get.isDarkMode ? kwhite : kblack,
                    child: Icon(Iconsax.close_square,
                        color: Get.isDarkMode ? kblack : kwhite),
                    onPressed: () {
                      clearNotifications(notificationController);
                      GoRouter.of(context).pop();
                    },
                  )
                : null,
      ),
    );
  }

  void clearNotifications(
      BizcardNotificationController notificationController) {
    final bizcardNotificationIds = notificationController.bizcardNotifications
        .map((notification) => notification.id)
        .toList();

    notificationController.clearNotification(bizcardNotificationIds);
  }
}

int calculateDaysBefore(DateTime currentDateTime, String notificationDate) {
  // Calculate the difference in days
  DateTime time = DateTime.parse(notificationDate);
  Duration difference = time.difference(time);
  return difference.inDays;
}
