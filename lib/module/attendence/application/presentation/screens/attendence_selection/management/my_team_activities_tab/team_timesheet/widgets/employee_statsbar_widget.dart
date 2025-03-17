import 'package:animate_do/animate_do.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmployeeStatsBar extends StatelessWidget {
  const EmployeeStatsBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        adjustHieght(10.h),
        // SingleChildScrollView(
        //   scrollDirection: Axis.horizontal,
        //   child: FadeInRight(
        //     animate: true,
        //     child: Row(
        //       children: [
        //         _buildStatsCard(
        //           context: context,
        //           title: 'Total working days',
        //           value: '200',
        //           total: '204',
        //           valueColor: Colors.teal,
        //           borderColor: kred,
        //         ),
        //         adjustWidth(12),
        //         _buildStatsCard(
        //             context: context,
        //             title: 'Overtime',
        //             value: '22 hrs',
        //             valueColor: Colors.amber,
        //             borderColor: kyellow),
        //         adjustWidth(12),
        //         _buildStatsCard(
        //           context: context,
        //           valueColor: neonShade,
        //           title: 'Late Login',
        //           value: '18 Hrs',
        //           // isDashed: true,
        //         ),
        //         adjustWidth(12),
        //         _buildStatsCard(
        //           context: context,
        //           title: 'Penalty',
        //           value: '1600',
        //           valueColor: neonShade,
        //         ),
        //         adjustWidth(12),
        //         _buildStatsCard(
        //           context: context,
        //           title: 'Overtime Bonus',
        //           value: '1900',
        //           valueColor: neonShade,
        //         ),
        //         adjustWidth(12),
        //         _buildStatsCard(
        //           context: context,
        //           title: 'Overall Bonus',
        //           value: '300',
        //           valueColor: neonShade,
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
        // adjustHieght(15.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(
              flex: 4,
              child: Text(
                'Date',
                style: Theme.of(context)
                    .textTheme
                    .displayMedium
                    ?.copyWith(fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                'Checkin',
                style: Theme.of(context)
                    .textTheme
                    .displayMedium
                    ?.copyWith(fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                'Checkout',
                style: Theme.of(context)
                    .textTheme
                    .displayMedium
                    ?.copyWith(fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                'Hours',
                style: Theme.of(context)
                    .textTheme
                    .displayMedium
                    ?.copyWith(fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
        // adjustHieght(10.h),
      ],
    );
  }

  Widget _buildStatsCard(
      {required String title,
      required String value,
      String? total,
      required Color valueColor,
      Color? borderColor,
      bool isDashed = false,
      required BuildContext context}) {
    return Container(
      width: 190.w,
      height: 70.h,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        // color: lightColr,
        border: borderColor != null
            ? Border.all(color: borderColor)
            : isDashed
                ? Border.all(
                    color: Colors.transparent,
                    style: BorderStyle.solid,
                    width: 1,
                  )
                : Border.all(
                    color: kGreyNormal.withOpacity(0.2),
                    style: BorderStyle.solid,
                    width: 1,
                  ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(value,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.bold,
                      color: valueColor)),
              if (total != null)
                Text(
                  '/$total',
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall
                      ?.copyWith(color: kred, fontSize: 13),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
