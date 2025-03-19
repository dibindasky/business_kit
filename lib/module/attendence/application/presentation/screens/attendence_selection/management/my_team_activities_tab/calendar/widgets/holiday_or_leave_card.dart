import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HolidayOrLeaveCard extends StatelessWidget {
  final String title;
  final String names;
  final String date;
  final Color borderClr;

  const HolidayOrLeaveCard({
    super.key,
    required this.title,
    required this.names,
    required this.date,
    required this.borderClr,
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      names,
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    adjustHieght(2.h),
                    Text(
                      date,
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ],
                ),
                // SizedBox(
                //   width: 100.w,
                //   height: 40,
                //   child: const Stack(
                //     alignment: Alignment.centerRight,
                //     children: [
                //       CircleAvatar(
                //         radius: 15,
                //         backgroundColor: kblack,
                //         backgroundImage: AssetImage(
                //           dummyPersonImage,
                //         ),
                //       ),
                //       Positioned(
                //         right: 15,
                //         child: CircleAvatar(
                //           radius: 15,
                //           backgroundColor: kwhite,
                //           backgroundImage: AssetImage(
                //             userProfileDummy,
                //           ),
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
