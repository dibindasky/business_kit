import 'package:bizkit/module/biz_card/application/controller/reminder/reminder_controller.dart';
import 'package:bizkit/module/biz_card/application/presentation/screens/reminder/widgets/reminders_lsit_tile_widget.dart';
import 'package:bizkit/module/biz_card/domain/model/reminder/reminders_success_responce/reminder.dart';
import 'package:bizkit/module/module_manager/application/controller/internet_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class UpcomingRemindersTab extends StatelessWidget {
  const UpcomingRemindersTab({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final reminderController = Get.find<ReminderController>();
    final internetConnectinController =
        Get.find<InternetConnectionController>();
    return Obx(
      () {
        if (reminderController.upcomingReminderLoading.value) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
            child: ShimmerLoader(
                itemCount: 6,
                height: 110.h,
                width: double.infinity,
                seprator: kHeight5),
          );
        } else if (!internetConnectinController.isConnectedToInternet.value &&
            reminderController.upcomingReminders.isEmpty) {
          return Center(
            child: SizedBox(
              width: 300.w,
              child: InternetConnectionLostWidget(
                onTap: () {
                  reminderController.fetchHistoryReminders();
                },
              ),
            ),
          );
        } else if (reminderController.upcomingReminders.isEmpty) {
          return Center(
            child: Text(
              'No upcoming reminders found',
              style: Theme.of(context).textTheme.displaySmall,
            ),
          );
        } else {
          return RefreshIndicator(
            onRefresh: () async {
              reminderController.fetchUpcomingReminders();
            },
            child: SingleChildScrollView(
              controller: reminderController.upcomingReminderScrollControler,
              child: Column(
                children: [
                  ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: reminderController.upcomingReminders.length + 2,
                    separatorBuilder: (context, index) => SizedBox(
                      height: 2.h,
                    ),
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      if (index >=
                              reminderController.upcomingReminders.length &&
                          reminderController
                              .upcomingReminderLoadMoreLoading.value) {
                        return ShimmerLoaderTile(
                          height: 110.h,
                          width: double.infinity,
                        );
                      } else if (index >=
                              reminderController.upcomingReminders.length &&
                          !reminderController
                              .upcomingReminderLoadMoreLoading.value) {
                        return SizedBox(
                          height: 50.h,
                        );
                      }

                      final Reminder upcomingReminder =
                          reminderController.upcomingReminders[index];
                      return RemindersListTile(
                        reminderController: reminderController,
                        reminder: upcomingReminder,
                      );
                    },
                  ),
                  adjustHieght(40)
                ],
              ),
            ),
          );
        }
      },
    );
  }
}
