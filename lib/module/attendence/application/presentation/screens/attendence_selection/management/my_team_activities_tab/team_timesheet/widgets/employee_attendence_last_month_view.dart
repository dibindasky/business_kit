import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/controller/team/team_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/management/my_team_activities_tab/team_timesheet/widgets/attendance_record_item.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/management/my_team_activities_tab/team_timesheet/widgets/employee_statsbar_widget.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class EmployeeAttendanceLastMonthCard extends StatelessWidget {
  const EmployeeAttendanceLastMonthCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TeamController>();
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {},
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        GoRouter.of(context).pop(context);
                      },
                      child: CircleAvatar(
                        backgroundColor:
                            Theme.of(context).colorScheme.onPrimary,
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          size: 18.sp,
                          color: Theme.of(context).colorScheme.onTertiary,
                        ),
                      ),
                    ),
                    adjustWidth(20.w),
                    Text(
                      controller.selectedTeamMember.value.name ?? "",
                      style: Theme.of(context).textTheme.displayMedium,
                    )
                  ],
                ),
                adjustHieght(15.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Card(
                      elevation: 0,
                      child: Container(
                        width: 140.w,
                        height: 30.h,
                        decoration: BoxDecoration(
                          // color: lightColr,
                          // border: Border.all(color: neonShade),
                          borderRadius: kBorderRadius5,
                        ),
                        child: Obx(
                          () => DropdownButtonHideUnderline(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: DropdownButton<String>(
                                // dropdownColor: klightDarkGrey,
                                isExpanded: true,
                                borderRadius: kBorderRadius5,
                                hint: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 6),
                                  child: Text(
                                    controller
                                        .selectedTimeSheetSortOption.value,
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall,
                                  ),
                                ),
                                items: controller.timeSheetSortOptions
                                    .map<DropdownMenuItem<String>>(
                                        (String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: EventButton(
                                      text: value,
                                      borderRadius: 5,
                                      textColr: kwhite,
                                      hieght: 35.h,
                                      onTap: () {
                                        GoRouter.of(context).pop();
                                        controller.changeTimeSheetSort(value);
                                      },
                                      width: double.infinity,
                                      color: const LinearGradient(
                                        colors: [
                                          kblack,
                                          kblack,
                                        ],
                                      ),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (String? value) {
                                  // GoRouter.of(context).pop();
                                  // controller.changeTimeSheetSort(value);
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                // adjustHieght(13.h),
                const EmployeeStatsBar(),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        adjustHieght(9.h),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: Obx(() {
                            if (controller.attendanceListLoading.value) {
                              return ShimmerLoader(
                                itemCount: 10,
                                height: 50.h,
                                width: double.infinity,
                                seprator: adjustHieght(10),
                              );
                            }
                            if (controller.attendenceList.isEmpty) {
                              return ErrorRefreshIndicator(
                                onRefresh: () {
                                  controller.getTeamMemberAttendance(
                                      value:
                                          controller.selectedTeamMember.value);
                                },
                                shrinkWrap: true,
                                errorMessage: 'No Records Found',
                                image: emptyNodata2,
                              );
                            }
                            return ListView.separated(
                              itemCount: controller.attendenceList.length,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                final data = controller.attendenceList[index];
                                return GestureDetector(
                                  onTap: () {
                                    // if (index < 2) {
                                    //   // Get.toNamed(
                                    //   //     Routes
                                    //   //         .attendenceEmployeeAttendanceTodayCard,
                                    //   //     id: 22,
                                    //   //     arguments: {
                                    //   //       'employeeName':
                                    //   //           widget.arguments?['employeeName'],
                                    //   //     });

                                    //   GoRouter.of(context).pushNamed(
                                    //       Routes
                                    //           .attendenceEmployeeAttendanceTodayCard,
                                    //       extra: {
                                    //         'employeeName': controller
                                    //                 .selectedTeamMember
                                    //                 .value
                                    //                 .name ??
                                    //             ""
                                    //       });
                                    // }
                                  },
                                  child: FadeInUp(
                                    animate: true,
                                    child: AttendanceRecordItem(
                                      date: data.date ?? '',
                                      location: data.status ?? 'N/A',
                                      checkIn: data.attendance?.attendaceRecord
                                              ?.first.loginTime ??
                                          'N/A',
                                      checkOut: data.attendance?.attendaceRecord
                                              ?.last.logoutTime ??
                                          'N/A',
                                      totalHours: data.attendance
                                              ?.calculateWorkingHours() ??
                                          '',
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder: (context, index) =>
                                  const SizedBox(height: 1),
                            );
                          }),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
