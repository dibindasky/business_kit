import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HolidayOrLeaveCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<String>? subtitles;
  final String description;
  final Color borderClr;
  final Color descriptionClr;

  const HolidayOrLeaveCard({
    super.key,
    required this.title,
    this.subtitle,
    this.subtitles,
    required this.description,
    required this.borderClr,
    this.descriptionClr = kblack,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      child: Container(
        width: 320.w,
        padding: const EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          borderRadius: kBorderRadius10,
          border: Border.all(
            color: borderClr.withOpacity(0.3),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.displayMedium,
            ),
            adjustHieght(7.h),
            if (subtitle != null)
              Row(
                children: [
                  Expanded(
                    child: Text(
                      subtitle!,
                      maxLines: 6,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ),
                ],
              ),
            if (subtitles?.isNotEmpty ?? false)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: subtitles!
                      .map((e) => _dateContainer(e, context))
                      .toList(),
                ),
              ),
            adjustHieght(2.h),
            Text(
              description,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                color: descriptionClr,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Container _dateContainer(String e, BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: kgrey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(5),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
      margin: const EdgeInsets.only(
        right: 5,
      ),
      child: Text(
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
        e,
        style: Theme.of(context)
            .textTheme
            .displayMedium
            ?.copyWith(fontSize: 12.sp),
      ),
    );
  }
}
