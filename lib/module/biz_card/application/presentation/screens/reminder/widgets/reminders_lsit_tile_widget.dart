import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/biz_card/application/controller/reminder/reminder_controller.dart';
import 'package:bizkit/module/biz_card/domain/model/reminder/reminders_success_responce/reminder.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class RemindersListTile extends StatelessWidget {
  const RemindersListTile({
    super.key,
    required this.reminderController,
    required this.reminder,
  });

  final ReminderController reminderController;
  final Reminder reminder;

  @override
  Widget build(BuildContext context) {
    return FadeIn(
      animate: true,
      child: GestureDetector(
        onTap: () {
          reminderController.getCardRemiderHistory(
              id: reminder.id ?? '', reminder: reminder);
          GoRouter.of(context)
              .pushNamed(Routes.reminderDetail, extra: reminder);
        },
        child: Card(
          // margin: index == reminderController.allReminders.length
          //     ? const EdgeInsets.only(bottom: 150)
          //     : null,
          elevation: 0,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      DateTimeFormater.formatTimeAMPMDate(
                          reminder.reminderDate ?? ''),
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(fontSize: 10),
                    ),
                    Text(
                      reminder.ownerName ?? '',
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(fontSize: 10),
                    )
                  ],
                ),
                kHeight10,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Iconsax.calendar_tick),
                        adjustWidth(10.w),
                        Text(
                          reminder.meetingLabel ?? '',
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                      ],
                    ),
                    CircleAvatar(
                      radius: 15,
                      child: reminder.profilePicture != null
                          ? NetworkImageWithLoader(
                              reminder.profilePicture ?? userProfileDummy,
                              radius: 50,
                            )
                          : Image.asset(userProfileDummy),
                    ),
                  ],
                ),
                adjustHieght(10.h),
                Text(
                  reminder.description ?? '',
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall
                      ?.copyWith(fontSize: 10, color: kGreyNormal),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
