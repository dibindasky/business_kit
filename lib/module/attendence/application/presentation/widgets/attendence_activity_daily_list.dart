import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/activity_container_widget.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActivityListDayWise extends StatelessWidget {
  const ActivityListDayWise({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your Activity',
                style: Theme.of(context)
                    .textTheme
                    .displaySmall
                    ?.copyWith(fontSize: 14.sp),
              ),
              adjustHieght(3.h),
              Text('Yesterday',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: kGreyNormal,
                        fontSize: 11.sp,
                      )),
            ],
          ),
        ),
        adjustHieght(10.h),
        SizedBox(
          height: 350.h,
          child: Padding(
            padding: const EdgeInsets.only(top: 5, bottom: 10),
            child: ListView.separated(
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return AttendenceActivityContainerWidget(
                    color: lightColr,
                    icon: (index == 1 || index == 3)
                        ? Icons.coffee
                        : Icons.logout,
                    title: (index == 1 || index == 3)
                        ? 'Coffee Break'
                        : 'Clock-Out',
                    subTitle: '31 Septermber 2023',
                    trailingStatus:
                        (index == 1 || index == 3) ? 'Break' : 'On-time',
                    trailingTime: '7 : 30',
                  );
                },
                separatorBuilder: (context, index) => kHeight5,
                itemCount: 10),
          ),
        ),
        kHeight40
      ],
    );
  }
}
