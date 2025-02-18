import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/request.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class LeaveDetailsBottomSheet extends StatelessWidget {
  const LeaveDetailsBottomSheet({
    super.key,
    required this.leave,
    required this.appliedDays,
    required this.isCustomDates,
    required this.displayDate,
    required this.textClr,
  });

  final Request leave;
  final int appliedDays;
  final bool isCustomDates;
  final String displayDate;
  final Color textClr;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                    radius: 25,
                    child: NetworkImageWithLoader(
                      radius: 50,
                      leave.profilePicture ?? '',
                      errorWidget: Text(
                        leave.name?.substring(0, 2).toUpperCase() ?? '',
                      ),
                    )),
                adjustWidth(5.w),
                Expanded(
                  child: Text(
                    " ${leave.name ?? ''} on ${leave.leaveCategory} Leave |  $appliedDays ${isCustomDates ? "Day" : "Days"}",
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(fontSize: 14.sp),
                  ),
                ),
              ],
            ),
            Divider(
              thickness: 1,
              color: kGreyNormal.withOpacity(0.3),
            ),
            adjustHieght(10.h),
            buildInfoRow(
              Icons.assignment_turned_in,
              'Leave Type',
              '${leave.leaveCategory?.capitalizeFirst} Leave',
              context,
            ),
            buildInfoRow(
              Icons.calendar_month,
              'From',
              displayDate,
              context,
              maxLines: 2,
            ),
            buildInfoRow(
              Icons.timelapse_outlined,
              'Duration',
              '$appliedDays ${isCustomDates ? "Day" : "Days"}',
              context,
            ),
            buildInfoRow(
              Icons.history,
              'Applied on',
              DateTimeFormater.formatTimeAMPMDate(leave.createdAt),
              context,
            ),
            buildInfoRow(
              Iconsax.status_up5,
              'Status',
              '${leave.status?.toUpperCase()}',
              context,
              textcolor: textClr,
            ),
            adjustHieght(10.h),
            Text('Reason',
                style: Theme.of(context)
                    .textTheme
                    .displaySmall
                    ?.copyWith(color: kGreyNormal)),
            adjustHieght(5.h),
            Text(leave.reason ?? '',
                textAlign: TextAlign.start,
                overflow: TextOverflow.ellipsis,
                maxLines: 3,
                style: Theme.of(context).textTheme.displaySmall),
            adjustHieght(15.h),
            if (leave.status == 'pending')
              Center(
                child: EventButton(
                    outlineBorder: true,
                    outlineBorderClr: kneon,
                    borderRadius: 5,
                    textColr: kneon,
                    width: 250.w,
                    text: 'Cancel Leave',
                    onTap: () {}),
              ),
            adjustHieght(5.h),
          ],
        ),
      ),
    );
  }
}

Widget buildInfoRow(
    IconData icon, String label, String value, BuildContext context,
    {int maxLines = 1, Color textcolor = kblack}) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 2.h),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                size: 14.w,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              label,
              maxLines: maxLines,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context)
                  .textTheme
                  .displaySmall
                  ?.copyWith(color: kGreyNormal),
            ),
          ],
        ),
        Text(
          " $value",
          maxLines: maxLines,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context)
              .textTheme
              .displaySmall
              ?.copyWith(color: textcolor),
        ),
      ],
    ),
  );
}
