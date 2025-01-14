import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AttendenceMsTeamTimesheetSearchBar extends StatelessWidget {
  const AttendenceMsTeamTimesheetSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320.w,
      height: 45.h,
      decoration: BoxDecoration(
        borderRadius: kBorderRadius15,
      ),
      child: TextField(
        style: Theme.of(context).textTheme.displaySmall,
        decoration: InputDecoration(
            border: InputBorder.none,
            hintText: 'Search Employee',
            hintStyle: Theme.of(context).textTheme.displaySmall,
            suffixIcon: const Icon(
              Icons.search,
            )),
      ),
    );
  }
}
