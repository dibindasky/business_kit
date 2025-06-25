import 'package:bizkit/module/attendence/application/controller/attendence/attendence_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/timesheet/time_sheet_screen.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/activity_container_widget.dart';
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
        Padding(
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

                // Get attendance records
                final attendanceRecords =
                    controller.attendence.value.attendance?.attendaceRecord ??
                        [];

                if (attendanceRecords.isEmpty) {
                  return Align(
                      alignment: Alignment.topCenter,
                      child: Text('No activities to show',
                          style: Theme.of(context).textTheme.displaySmall));
                }

                // Calculate total items (login and logout entries)
                int totalItems = 0;
                for (var record in attendanceRecords) {
                  if (record.loginTime != null) totalItems++;
                  if (record.logoutTime != null) totalItems++;
                }

                return SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: [
                      ListView.separated(
                        reverse: true,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        separatorBuilder: (context, index) => kHeight5,
                        itemCount: totalItems,
                        itemBuilder: (context, index) {
                          // Find the correct record and determine if it's a login or logout
                          int currentRecord = 0;
                          bool isLogin = true;
                          int processedItems = 0;

                          for (int i = 0; i < attendanceRecords.length; i++) {
                            if (attendanceRecords[i].loginTime != null) {
                              if (processedItems == index) {
                                currentRecord = i;
                                isLogin = true;
                                break;
                              }
                              processedItems++;
                            }

                            if (attendanceRecords[i].logoutTime != null) {
                              if (processedItems == index) {
                                currentRecord = i;
                                isLogin = false;
                                break;
                              }
                              processedItems++;
                            }
                          }

                          final record = attendanceRecords[currentRecord];

                          // Get marked by information
                          String markedByText = '';
                          if (isLogin && record.loginMarkedBy != null) {
                            markedByText =
                                'Marked by: ${record.loginMarkedBy?.name ?? ''}';
                          } else if (!isLogin &&
                              record.logoutMarkedBy != null) {
                            markedByText =
                                'Marked by: ${record.logoutMarkedBy?.name ?? ''}';
                          }

                          return AttendenceActivityContainerWidget(
                            color: isLogin
                                ? const Color(0xFFE3F8E9)
                                : const Color(
                                    0xFFFEC8C3), // Green for login, Red for logout
                            icon: isLogin ? Icons.login : Icons.logout,
                            title: isLogin ? 'Clock-In' : 'Clock-Out',
                            subTitle: isLogin
                                ? (record.loginLocationString ?? '')
                                : (record.logoutLocationString ?? '')
                            //  markedByText.isEmpty
                            //     ? (record.loginLocationString ??
                            //         'Location not available')
                            //     : markedByText
                            ,
                            trailingStatus: '',
                            trailingTime: isLogin
                                ? (record.loginTime ?? '')
                                : (record.logoutTime ?? ''),
                            width: double.infinity,
                          );
                        },
                      ),
                      if (controller.attendence.value.attendance
                              ?.lateLoginRequestId !=
                          null)
                        LateOrEarlyLogs(
                            title: 'Late Login',
                            subTitle: controller.attendence.value.attendance
                                        ?.lateLoginAcceptedBy !=
                                    null
                                ? ("Accepted by:\n${controller.attendence.value.attendance?.lateLoginAcceptedBy?.name ?? ''}")
                                : controller.attendence.value.attendance
                                            ?.lateLoginRejectedBy !=
                                        null
                                    ? ("Rejected by:\n${controller.attendence.value.attendance?.lateLoginRejectedBy?.name ?? ''}")
                                    : 'Requested',
                            status: controller.attendence.value.attendance
                                        ?.lateLoginAcceptedBy !=
                                    null
                                ? true
                                : controller.attendence.value.attendance
                                            ?.lateLoginRejectedBy !=
                                        null
                                    ? false
                                    : null),
                      if (controller.attendence.value.attendance
                              ?.earlyLogoutRequestId !=
                          null)
                        LateOrEarlyLogs(
                            title: 'Early Logout',
                            subTitle: controller.attendence.value.attendance
                                        ?.earlyLogoutAcceptedBy !=
                                    null
                                ? ("Accepted by:\n${controller.attendence.value.attendance?.earlyLogoutAcceptedBy?.name ?? ''}")
                                : controller.attendence.value.attendance
                                            ?.earlyLogoutRejectedBy !=
                                        null
                                    ? ("Rejected by:\n${controller.attendence.value.attendance?.earlyLogoutRejectedBy?.name ?? ''}")
                                    : 'Requested',
                            status: controller.attendence.value.attendance
                                        ?.earlyLogoutAcceptedBy !=
                                    null
                                ? true
                                : controller.attendence.value.attendance
                                            ?.earlyLogoutRejectedBy !=
                                        null
                                    ? false
                                    : null),
                    ],
                  ),
                );
              },
            )),
        kHeight15,
        kHeight40
      ],
    );
  }
}
