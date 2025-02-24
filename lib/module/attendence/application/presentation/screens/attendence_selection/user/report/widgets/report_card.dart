import 'package:animate_do/animate_do.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReportCard extends StatelessWidget {
  final Color color;
  final Color textColor;
  final String title1;
  final String? status;
  final String? date;
  final IconData? icon;
  final Color? iconColor;
  final VoidCallback? onTap;

  const ReportCard({
    super.key,
    required this.color,
    required this.title1,
    this.onTap,
    this.status,
    this.date,
    this.icon,
    this.iconColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInRight(
      animate: true,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.all(5),
          width: 200.w,
          height: 90,
          decoration: BoxDecoration(
            color: icon != null ? color : knill,
            border: icon == null ? Border.all() : null,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  textAlign: TextAlign.start,
                  title1,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(color: textColor),
                ),
              ),
              if (icon != null)
                Row(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Icon(
                          icon,
                          color: iconColor,
                        ),
                      ),
                    ),
                    kWidth20,
                    Text(
                      status ?? '',
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: textColor, fontSize: 14.sp),
                    ),
                  ],
                ),
              Text(
                date ?? "",
                style: Theme.of(context)
                    .textTheme
                    .displaySmall
                    ?.copyWith(color: kGreyDark),
              ),
              kHeight20
            ],
          ),
        ),
      ),
    );
  }
}
