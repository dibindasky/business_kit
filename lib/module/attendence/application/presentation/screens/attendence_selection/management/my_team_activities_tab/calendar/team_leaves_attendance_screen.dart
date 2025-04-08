import 'package:bizkit/module/attendence/application/controller/team/team_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/management/my_team_activities_tab/calendar/widgets/appbar.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/management/my_team_activities_tab/leave%20&%20requests/widgets/upcoming_leaves_card.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/request.dart';
import 'package:bizkit/utils/animations/expansion_tile.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/extensions/string/string_extensions.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:bizkit/utils/widgets/easy_date_time_calendar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ScreenTeamAttendanceAndLeavesList extends StatelessWidget {
  const ScreenTeamAttendanceAndLeavesList({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TeamController>();
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              adjustHieght(5),
              const AttendenceMsCalendarAppbar(title: 'Team Calendar'),
              Obx(
                () => DateSelectionAttendanceTimeSheet(
                  loading: false,
                  onPressed: (date) {
                    controller.getMyTeamAttendance(date: date);
                  },
                  firstDate: DateTime(DateTime.now().year, 1, 1),
                  lastDate: DateTime(DateTime.now().year, 12, 31),
                  focusDate: controller.selectedDateForTeamAttendance.value,
                ),
              ),
              adjustHieght(5),
              Expanded(
                child: Obx(
                  () {
                    if (controller.teamAttendanceLoading.value) {
                      return ShimmerLoader(
                        height: 100,
                        itemCount: 20,
                        seprator: kHeight10,
                        width: double.infinity,
                      );
                    } else if (controller.myTeamAttendenceList.isEmpty) {
                      return SizedBox(
                        height: 390.h,
                        child: ErrorRefreshIndicator(
                          onRefresh: () {
                            controller.getMyTeamAttendance();
                          },
                          image: emptyNodata2,
                          errorMessage: 'No team found',
                          refreshOrTryAgain:
                              !controller.errorTeamListFetching.value,
                        ),
                      );
                    }
                    return RefreshIndicator(
                      onRefresh: () async {
                        await controller.getMyTeamAttendance();
                      },
                      child: ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        controller: controller.teamAttendanceListContoller,
                        shrinkWrap: true,
                        itemCount: controller.myTeamAttendenceList.length +
                            (controller.teamAttendanceLoadMore.value ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index == controller.myTeamAttendenceList.length) {
                            return const ShimmerLoaderTile(
                                height: 70, width: double.infinity);
                          }
                          final data = controller.myTeamAttendenceList[index];
                          return Obx(() {
                            return CustomExpansionTileWidget(
                              // isBorder: false,
                              child: ListTile(
                                leading: CircleAvatar(
                                    child: NetworkImageWithLoader(
                                  radius: 360,
                                  data.profilePicture ?? '',
                                  errorWidget: const CircleAvatar(
                                    child: Icon(Icons.person),
                                  ),
                                )),
                                title: Text(data.name ?? 'N/A',
                                    style: theme.textTheme.labelMedium),
                                subtitle:
                                    controller.teamLeavesLoadingLoading.value
                                        ? ShimmerLoaderTile(
                                            height: 8.h, width: 20.h)
                                        : Text(
                                            data.status == 'present'
                                                ? 'Present'
                                                : (controller.leavesOfEmp[data.employeeId] != null &&
                                                        controller.leavesOfEmp[data.employeeId] !=
                                                            [])
                                                    ? (controller.leavesOfEmp[data.employeeId]!
                                                            .any((e) =>
                                                                e.status ==
                                                                'approved')
                                                        ? "On Leave"
                                                        : (controller.leavesOfEmp[data.employeeId]!
                                                                .any((e) =>
                                                                    e.status ==
                                                                    'rejected')
                                                            ? 'Rejected Requests'
                                                            : "Leave Requested"))
                                                    : controller
                                                            .selectedDateForTeamAttendance
                                                            .value
                                                            .isAfter(
                                                                DateTime.now())
                                                        ? 'No status'
                                                        : (data.status ?? '')
                                                            .capitalizeFirstChar(),
                                            style: theme.textTheme.labelSmall
                                                ?.copyWith(
                                              color: controller
                                                      .selectedDateForTeamAttendance
                                                      .value
                                                      .isAfter(DateTime.now())
                                                  ? kGreyNormal
                                                  : data.status == 'absent'
                                                      ? kred
                                                      : data.status == 'present'
                                                          ? kgreen
                                                          : kyellow,
                                            ),
                                          ),
                                trailing: Text(
                                    data.attendance?.calculateWorkingHours() ??
                                        '00h:00m',
                                    style: theme.textTheme.labelMedium),
                              ),
                              children: [
                                const Divider(
                                    thickness: 0.1,
                                    endIndent: 20,
                                    indent: 20,
                                    height: 0),
                                Obx(() {
                                  if (controller
                                      .teamLeavesLoadingLoading.value) {
                                    return const ShimmerLoaderTile(
                                        height: 50, width: double.infinity);
                                  } else if (controller
                                              .leavesOfEmp[data.employeeId] ==
                                          null ||
                                      controller.leavesOfEmp[data.employeeId]!
                                          .isEmpty) {
                                    return Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        adjustHieght(5),
                                        Text('Found No Leaves Request',
                                            style: theme.textTheme.displaySmall),
                                      ],
                                    );
                                  } else {
                                    return ListView.builder(
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        shrinkWrap: true,
                                        itemCount: controller
                                            .leavesOfEmp[data.employeeId]!
                                            .length,
                                        itemBuilder: (context, index) {
                                          final leaveReq =
                                              controller.leavesOfEmp[
                                                  data.employeeId]![index];
                                          return UpcomingLeavesCard(
                                            showProfilePicture: false,
                                            leaveStatus: leaveReq.status ?? '',
                                            ifPastOrUpcoming: true,
                                            requestId: leaveReq.id ?? '',
                                            imageUrl:
                                                leaveReq.profilePicture ?? '',
                                            appliedDays:
                                                '${_calculateAppliedDays(leaveReq)} Days',
                                            date: _formatLeaveDates(leaveReq),
                                            employeeName: leaveReq.name ?? '',
                                            lastLeave: 'Jan 1st 2024',
                                            leaveBalance: '15',
                                            reason: leaveReq.reason ?? '',
                                            pastRequests: leaveReq,
                                            upcomingRequests: null,
                                            request: leaveReq,
                                          );
                                        });
                                  }
                                })
                              ],
                            );
                          });
                        },
                        separatorBuilder: (context, index) => adjustHieght(5),
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  /// Calculates applied days
  int _calculateAppliedDays(Request leave) {
    if (leave.fromDate != null && leave.toDate != null) {
      return DateTime.parse(leave.toDate ?? "")
              .difference(DateTime.parse(leave.fromDate ?? ""))
              .inDays +
          1;
    } else if (leave.customDates != null) {
      return leave.customDates?.length ?? 0;
    }
    return 1;
  }

  /// Formats leave date string
  String _formatLeaveDates(Request leave) {
    String fromDateStr = leave.fromDate ?? '';
    String toDateStr = leave.toDate ?? '';
    List<String> customDates = leave.customDates ?? [];

    try {
      if (fromDateStr.isNotEmpty && toDateStr.isNotEmpty) {
        return "${DateTimeFormater.formatDateAsMonthDay(fromDateStr)} to ${DateTimeFormater.formatDateAsMonthDay(toDateStr)}";
      } else if (customDates.isNotEmpty) {
        return customDates
            .map((date) => DateTimeFormater.formatDateAsMonthDay(date))
            .join(", ");
      } else if (fromDateStr.isNotEmpty) {
        return DateTimeFormater.formatDateAsMonthDay(fromDateStr);
      }
    } catch (e) {
      debugPrint("Error formatting leave dates: $e");
      return "Invalid Date";
    }
    return "Invalid Date";
  }
}
