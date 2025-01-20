import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AttendanceRecordItem extends StatelessWidget {
  final String date;
  final String location;
  final String checkIn;
  final String checkOut;
  final String totalHours;

  const AttendanceRecordItem({
    Key? key,
    required this.date,
    required this.location,
    required this.checkIn,
    required this.checkOut,
    required this.totalHours,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 5),
        decoration: BoxDecoration(
          // color: lightColr,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  date,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                adjustHieght(2.h),
                Text(location, style: Theme.of(context).textTheme.displaySmall),
              ],
            ),
            SizedBox(
              height: 30.h,
              child: VerticalDivider(
                color: kGreyNormal.withOpacity(0.3),
                thickness: 1,
              ),
            ),
            Text(
              checkIn,
              style: Theme.of(context).textTheme.displaySmall,
            ),
            SizedBox(
              height: 30.h,
              child: VerticalDivider(
                color: kGreyNormal.withOpacity(0.3),
                thickness: 1,
              ),
            ),
            Text(
              checkOut,
              style: Theme.of(context).textTheme.displaySmall,
            ),
            SizedBox(
              height: 30.h,
              child: VerticalDivider(
                color: kGreyNormal.withOpacity(0.3),
                thickness: 1,
              ),
            ),
            Text(
              totalHours,
              style: Theme.of(context).textTheme.displaySmall,
            )
          ],
        ),
      ),
    );
  }
}
