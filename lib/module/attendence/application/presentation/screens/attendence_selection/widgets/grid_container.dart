import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../utils/constants/colors.dart';
import '../../../../../../../utils/constants/constant.dart';

class AttendenceGridContainer extends StatelessWidget {
  final imageUrl;
  final String title;
  final void Function() onTap;
  const AttendenceGridContainer(
      {super.key,
      required this.imageUrl,
      required this.title,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 1,
        child: Container(
          decoration: BoxDecoration(
            // border: Border.all(color: Theme.of(context).colorScheme.primary),
            borderRadius: kBorderRadius10,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                imageUrl,
                width: 47.w,
                height: 30.h,
              ),
              adjustHieght(5.h),
              Text(
                title,
                maxLines: 2,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.displaySmall,
              )
            ],
          ),
        ),
      ),
    );
  }
}
