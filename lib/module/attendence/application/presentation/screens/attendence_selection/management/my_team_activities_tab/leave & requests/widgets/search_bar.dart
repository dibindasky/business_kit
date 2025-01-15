import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AttendenceMsLeaveRequestsSearchBar extends StatelessWidget {
  const AttendenceMsLeaveRequestsSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320.w,
      // height: 50.h,
      decoration: BoxDecoration(
        borderRadius: kBorderRadius15,
      ),
      child: TextField(
        onTapOutside: (event) => FocusScope.of(context).unfocus(),
        style: Theme.of(context).textTheme.displaySmall,
        decoration: InputDecoration(
            disabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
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
