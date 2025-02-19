import 'package:animate_do/animate_do.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReportCard extends StatelessWidget {
  final Color color;
  final Color textColor;
  final String title1;
  final String? title2;
  final IconData? icon;
  final Color? iconColor;
  final VoidCallback? onTap;

  const ReportCard({
    super.key,
    required this.color,
    required this.title1,
    this.onTap,
    this.title2,
    this.icon,
    this.iconColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInRight(
      animate: true,
      child: GestureDetector(
        onTap:
          onTap
        ,
        child: Container(
          margin: EdgeInsets.all(5),
          width: 200.w,
          height: 90,
          decoration: BoxDecoration(
            color: icon != null ? color : knill,
            border: icon == null ? Border.all() : null,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Column(
            mainAxisAlignment:
                icon != null ? MainAxisAlignment.end : MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  if (icon != null)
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
                  Center(
                    child: Text(
                      textAlign: TextAlign.center,
                      title1,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: textColor),
                    ),
                  ),
                  Center(
                    child: Text(
                      title2 ?? '',
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: textColor, fontSize: 14.sp),
                    ),
                  ),
                  kHeight20
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
