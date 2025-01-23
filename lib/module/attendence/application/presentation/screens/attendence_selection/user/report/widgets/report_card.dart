import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../../utils/constants/colors.dart';

class ReportCard extends StatelessWidget {
  final Color color;
  final Color textColor;
  final String title1;
  final String? title2;
  final IconData? icon;
  final Color? iconColor;

  const ReportCard({
    super.key,
    required this.color,
    required this.title1,
    this.title2,
    this.icon,
    this.iconColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200.w,
      height: 106,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null)
            Padding(
              padding: const EdgeInsets.only(left: 10.0, bottom: 0),
              child: Icon(
                icon,
                color: iconColor,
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
            child: Text(title2 ?? '',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: textColor)),
          ),
        ],
      ),
    );
  }
}
