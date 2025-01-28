import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/management/my_team_activities_tab/team_timesheet/widgets/attendance_record_item.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/management/my_team_activities_tab/team_timesheet/widgets/employee_statsbar_widget.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class EmployeeAttendanceLastMonthCard extends StatefulWidget {
  final Map<String, dynamic>? arguments;

  const EmployeeAttendanceLastMonthCard({super.key, this.arguments});

  @override
  State<EmployeeAttendanceLastMonthCard> createState() =>
      _EmployeeAttendanceLastMonthCardState();
}

class _EmployeeAttendanceLastMonthCardState
    extends State<EmployeeAttendanceLastMonthCard> {
  String? _selectedModeOfWork = 'Last month';

  @override
  Widget build(BuildContext context) {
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
                      widget.arguments?['employeeName'],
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
                        child: DropdownButtonHideUnderline(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: DropdownButton<String>(
                              // dropdownColor: klightDarkGrey,
                              isExpanded: true,
                              borderRadius: kBorderRadius5,
                              hint: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 6),
                                child: Text(
                                  _selectedModeOfWork ?? 'Today',
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                              ),
                              items: <String>[
                                'Today',
                                'Last week',
                                'Last month',
                                'Two month',
                              ].map<DropdownMenuItem<String>>((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: EventButton(
                                    text: value,
                                    borderRadius: 5,
                                    textColr: kwhite,
                                    hieght: 35.h,
                                    onTap: () {},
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
                                setState(() {
                                  _selectedModeOfWork = value;
                                });
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                adjustHieght(13.h),
                const EmployeeStatsBar(),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        adjustHieght(9.h),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    if (index < 2) {
                                      // Get.toNamed(
                                      //     Routes
                                      //         .attendenceEmployeeAttendanceTodayCard,
                                      //     id: 22,
                                      //     arguments: {
                                      //       'employeeName':
                                      //           widget.arguments?['employeeName'],
                                      //     });

                                      GoRouter.of(context).pushNamed(
                                          Routes
                                              .attendenceEmployeeAttendanceTodayCard,
                                          extra: {
                                            'employeeName': widget
                                                .arguments?['employeeName']
                                          });
                                    }
                                  },
                                  child: FadeInUp(
                                    animate: true,
                                    child: const AttendanceRecordItem(
                                      date: '31 June 2024',
                                      location: 'Office',
                                      checkIn: '09:30',
                                      checkOut: '16:30',
                                      totalHours: '22:30',
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder: (context, index) =>
                                  const SizedBox(height: 1),
                              itemCount: 10),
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
