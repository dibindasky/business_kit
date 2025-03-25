import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/controller/holiday/holiday_controller.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/attendence/application/controller/team/team_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/management/my_team_activities_tab/calendar/widgets/holiday_or_leave_card.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/calender/widgets/calender_widget.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/marquee/overflow_marquee_text.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class AttendenceMsCalendarTabsViewSection extends StatelessWidget {
  final TabController tabController;
  AttendenceMsCalendarTabsViewSection({super.key, required this.tabController});
  final TextEditingController datePicker = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final holidayController = Get.find<HolidayController>();
    final teamController = Get.find<TeamController>();
    return Expanded(
      child: TabBarView(
        controller: tabController,
        children: [
          // All tab with calender
          SingleChildScrollView(
            child: Column(
              children: [
                Card(
                  color: kwhite,
                  elevation: 1,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ClipRRect(
                      borderRadius: kBorderRadius10,
                      child: const CalendarWidget(
                        leaves: false,
                        todayHighlightColor: kyellow,
                      ),
                    ),
                  ),
                ),
                adjustHieght(10.h),
                Obx(() {
                  if (holidayController.isFetchingHolidays.value) {
                    return ListView.separated(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 10,
                      shrinkWrap: true,
                      separatorBuilder: (context, index) => adjustHieght(5),
                      itemBuilder: (context, index) => ShimmerLoaderTile(
                          height: 70.h, width: double.infinity),
                    );
                  }
                  if (holidayController.sortedHolidays.isEmpty) {
                    return ErrorRefreshIndicator(
                      physics: const NeverScrollableScrollPhysics(),
                      image: emptyNodata2,
                      shrinkWrap: true,
                      onRefresh: () {
                        Get.find<HolidayController>().getHolidayInDateRange(
                            start: Get.find<LeaveController>().fromDateView,
                            end: Get.find<LeaveController>().endDateView);
                      },
                      errorMessage: 'No holiday found',
                    );
                  }
                  return Obx(() => ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: holidayController.sortedHolidays.length,
                        itemBuilder: (context, index) {
                          final data = holidayController.sortedHolidays[index];
                          return HolidayOrLeaveCard(
                            borderClr: Theme.of(context).colorScheme.error,
                            date: data.description ?? '',
                            names: (data.label ?? [])
                                .toString()
                                .replaceFirst('[', '')
                                .replaceFirst(']', ''),
                            title: data.date ?? '',
                          );
                        },
                      ));
                }),
              ],
            ),
          ),
          // Holidays list of the year
          Obx(() {
            if (holidayController.isFetchingHolidays.value) {
              return ListView.separated(
                itemCount: 10,
                shrinkWrap: true,
                separatorBuilder: (context, index) => adjustHieght(5),
                itemBuilder: (context, index) =>
                    ShimmerLoaderTile(height: 70.h, width: double.infinity),
              );
            }
            if (holidayController.holidays.isEmpty) {
              return ErrorRefreshIndicator(
                image: emptyNodata2,
                shrinkWrap: true,
                onRefresh: () {
                  Get.find<HolidayController>().getHolidayInDateRange(
                      start: Get.find<LeaveController>().fromDateView,
                      end: Get.find<LeaveController>().endDateView);
                },
                errorMessage: 'No holiday found',
              );
            }
            return ListView.builder(
              shrinkWrap: true,
              itemCount: holidayController.holidays.length,
              itemBuilder: (context, index) {
                final data = holidayController.holidays[index];
                return HolidayOrLeaveCard(
                  borderClr: holidayBorderClr,
                  date: data.description ?? '',
                  names: (data.label ?? [])
                      .toString()
                      .replaceFirst('[', '')
                      .replaceFirst(']', ''),
                  title: data.date ?? '',
                );
              },
            );
          }),
          // Team leaves
          const AttendanceMsLeavesTeamWidgetTab(),
        ],
      ),
    );
  }
}

class AttendanceMsLeavesTeamWidgetTab extends StatelessWidget {
  const AttendanceMsLeavesTeamWidgetTab({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final teamController = Get.find<TeamController>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      teamController.getMyTeam();
    });
    return Obx(() {
      if (teamController.myTeamListLoading.value) {
        return ListView.separated(
          itemCount: 10,
          shrinkWrap: true,
          separatorBuilder: (context, index) => adjustHieght(5),
          itemBuilder: (context, index) =>
              ShimmerLoaderTile(height: 150.h, width: double.infinity),
        );
      }
      if (teamController.myTeams.isEmpty) {
        return ErrorRefreshIndicator(
          image: emptyNodata2,
          shrinkWrap: true,
          onRefresh: () {
            teamController.getMyTeam();
          },
          errorMessage: 'No teams found',
        );
      }
      return RefreshIndicator(
        onRefresh: () async {
          await teamController.getMyTeam();
        },
        child: ListView.separated(
          itemCount: teamController.myTeams.length,
          separatorBuilder: (context, index) => adjustHieght(5),
          itemBuilder: (context, index) {
            final data = teamController.myTeams[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 2),
              child: Card(
                elevation: 1,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: HolidayOrLeaveCard(
                        borderClr: Theme.of(context).primaryColor,
                        date: 'Head : ${data.teamHead?.name ?? 'N/A'}',
                        names: '${(data.teamMembers?.length ?? 0)} members',
                        title: data.teamName ?? "N/A",
                      ),
                    ),
                    SizedBox(
                      height: 70.h,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: (data.teamMembers?.length ?? 0) + 1,
                        itemBuilder: (context, index) {
                          final member = index == 0
                              ? data.teamHead!
                              : data.teamMembers![index - 1];
                          return Padding(
                            padding: EdgeInsets.only(
                                left: index == 0 ? 10 : 0,
                                right:
                                    index == data.teamMembers?.length ? 10 : 0),
                            child: SizedBox(
                              width: 70.h,
                              child: Card(
                                elevation: index == 0 ? 3 : 1,
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      CircleAvatar(
                                        child: NetworkImageWithLoader(
                                          member.profilePicture ?? '',
                                          radius: 360,
                                          errorWidget: const CircleAvatar(
                                            child: Icon(Icons.person),
                                          ),
                                        ),
                                      ),
                                      OverflowMarqueeText(
                                        text: member.name ?? '',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelSmall,
                                        milliseconds: 100,
                                      )
                                    ]),
                              ),
                            ),
                          );
                        },
                        separatorBuilder: (context, index) => adjustWidth(5),
                      ),
                    ),
                    adjustHieght(10),
                    EventButton(
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        borderRadius: 10,
                        showGradiant: false,
                        text: 'Check Team Leaves Status',
                        onTap: () {
                          GoRouter.of(context).pushNamed(
                              Routes.attendanceMSTeamAttendanceAndLeaves);
                          teamController.getMyTeamAttendance(team: data);
                        },
                        width: double.infinity),
                    adjustHieght(10),
                  ],
                ),
              ),
            );
          },
        ),
      );
    });
  }
}
