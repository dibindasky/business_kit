import 'dart:developer';

import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SubTaskDetailView extends StatelessWidget {
  const SubTaskDetailView({
    super.key,
    this.subTaskDes,
    this.subTaskTitle,
    this.duration,
  });

  final String? subTaskTitle;
  final String? duration;
  final String? subTaskDes;

  @override
  Widget build(BuildContext context) {
    String? formattedDuration = _formatDuration(duration);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: kBorderRadius10,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        decoration: BoxDecoration(
          borderRadius: kBorderRadius10,
        ),
        child: Container(
          padding: const EdgeInsets.all(5),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                adjustWidth(25.w),
                Expanded(
                  child: Text(
                    overflow: TextOverflow.ellipsis,
                    subTaskTitle ?? '',
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(fontSize: 15),
                  ),
                ),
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
            Divider(color: kGreyNormal.withOpacity(0.2), indent: 0),
            adjustHieght(10.h),
            Text(
              subTaskDes ?? '',
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .displaySmall
                  ?.copyWith(fontSize: 11, color: kGreyNormal),
            ),
            adjustHieght(10.h),
            if (formattedDuration != null)
              Text(
                textAlign: TextAlign.center,
                'Total Time Taken: $formattedDuration',
                style: Theme.of(context).textTheme.displaySmall,
              ),
            adjustHieght(10.h),
          ]),
        ),
      ),
    );
  }

  String? _formatDuration(String? duration) {
    if (duration == null || duration.isEmpty) return null;
    try {
      List<String> parts = duration.split(', ');
      int days = 0;
      String timePart = duration;

      // Extract days if present
      if (parts.length == 2) {
        days = int.parse(parts[0].split(' ')[0]);
        timePart = parts[1];
      }

      List<String> timeParts = timePart.split(':');
      if (timeParts.length < 3) return duration;

      final int hours = int.parse(timeParts[0]);
      final int minutes = int.parse(timeParts[1]);

      StringBuffer result = StringBuffer();

      if (days > 0) result.write('$days days ');
      result.write('$hours hours ');
      result.write('$minutes minutes');

      return result.toString().trim();
    } catch (e) {
      log('Error formatting duration: $e');
      return duration;
    }
  }
}
