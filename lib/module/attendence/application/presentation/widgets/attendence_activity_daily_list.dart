import 'package:bizkit/module/attendence/application/controller/attendence/attendence_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/activity_container_widget.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/home_dialogs/break_in_confirmation_dialog.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/break.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ActivityListDayWise extends StatelessWidget {
  const ActivityListDayWise({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AttendenceController>();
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
              Text('Today',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: kGreyNormal,
                        fontSize: 11.sp,
                      )),
            ],
          ),
        ),
        adjustHieght(10.h),
        SizedBox(
          // height: 350.h,
          width: double.infinity,
          child: Padding(
              padding: const EdgeInsets.only(top: 5, bottom: 10),
              child: Obx(
                () {
                  if (controller.attendenceLoading.value) {
                    return ShimmerLoader(
                      itemCount: 5,
                      height: 80,
                      width: double.infinity,
                      seprator: adjustHieght(5),
                    );
                  }
                  final breaksLength =
                      controller.attendence.value.attendance?.breaks?.length ??
                          0;
                  final listLength = breaksLength +
                      (controller.attendence.value.attendance?.loginTime
                                  ?.isNotEmpty ??
                              false
                          ? 1
                          : 0) +
                      (controller.attendence.value.attendance?.logoutTime
                                  ?.isNotEmpty ??
                              false
                          ? 1
                          : 0);
                  final clockOut =
                      controller.attendence.value.attendance?.logoutTime !=
                          null;
                  if (listLength == 0) {
                    return Align(
                        alignment: Alignment.topCenter,
                        child: Text('No activites to show',
                            style: Theme.of(context).textTheme.displaySmall));
                  }
                  return Expanded(
                    child: ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      separatorBuilder: (context, index) => kHeight5,
                      itemCount: listLength + 1,
                      itemBuilder: (context, index) {
                        if (index >= listLength) return adjustHieght(30);
                        Break? breakModel;
                        bool clockouts =
                            clockOut && (index == (listLength + 1));
                        return Obx(() {
                          if (!(clockouts || index == 0)) {
                            breakModel = controller.attendence.value.attendance
                                ?.breaks?[index - 1];
                          }
                          return AttendenceActivityContainerWidget(
                            color: lightColr,
                            icon: index == 0
                                ? Icons.login
                                : clockouts
                                    ? Icons.logout
                                    : Icons.coffee,
                            title: index == 0
                                ? 'Clock-In'
                                : clockouts
                                    ? 'Clock-Out'
                                    : 'Break',
                            subTitle: index == 0 || clockouts
                                ? (controller
                                        .attendence.value.attendance?.date ??
                                    'Date')
                                : breakModel?.label ?? 'break',
                            trailingStatus: index == 0
                                ? 'On time'
                                : clockouts
                                    ? 'On time'
                                    : breakModel?.breakInTime ?? '',
                            trailingTime: index == 0
                                ? controller.attendence.value.attendance
                                        ?.loginTime ??
                                    ''
                                : clockouts
                                    ? controller.attendence.value.attendance
                                            ?.logoutTime ??
                                        ''
                                    : breakModel?.breakOutTime ?? 'time',
                            breaks: breakModel,
                            // send brekInTap only while a break is active
                            breakInTap: index == 0 ||
                                    clockouts ||
                                    (breakModel?.breakInTime != null)
                                ? null
                                : () {
                                    showBreakInDialog(
                                        context: context, id: breakModel?.id);
                                  },
                            // break loading
                            breakLoading: (index == 0 || clockouts)
                                ? false
                                : (breakModel?.breakOutTime == null &&
                                    controller.beakOutLoading.value &&
                                    breakModel?.id ==
                                        controller.breakInLoadingId.value),
                          );
                        });
                      },
                    ),
                  );
                },
              )),
        ),
        kHeight40
      ],
    );
  }
}
