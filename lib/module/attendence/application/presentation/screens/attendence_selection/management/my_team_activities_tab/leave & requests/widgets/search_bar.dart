import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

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
            border: InputBorder.none,
            fillColor: knill,
            hintText: 'Search Employee',
            enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: kGreyNormal.withOpacity(
                    0.8,
                  ),
                ),
                borderRadius: kBorderRadius10),
            focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: kneon),
                borderRadius: kBorderRadius10),
            hintStyle: Theme.of(context)
                .textTheme
                .displaySmall
                ?.copyWith(color: kGreyNormal.withOpacity(0.9)),
            suffixIcon: const Icon(
              Iconsax.search_status,
            )),
      ),
    );
  }
}
