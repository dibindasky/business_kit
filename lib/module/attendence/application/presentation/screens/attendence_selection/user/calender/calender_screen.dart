import 'package:animate_do/animate_do.dart';
import 'package:bizkit/module/attendence/application/controller/leave/leave_controller.dart';
import 'package:bizkit/module/biz_card/application/presentation/screens/home/widgets/scroll_to_top_button.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import 'package:bizkit/module/attendence/application/controller/holiday/holiday_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/calender/widgets/calender_widget.dart';
import 'package:bizkit/utils/extensions/string/string_extensions.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';

class AttendenceCalenderScreen extends StatefulWidget {
  const AttendenceCalenderScreen({Key? key}) : super(key: key);

  @override
  State<AttendenceCalenderScreen> createState() =>
      _AttendenceCalenderScreenState();
}

class _AttendenceCalenderScreenState extends State<AttendenceCalenderScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final holidayController = Get.find<HolidayController>();
    final leavesController = Get.find<LeaveController>();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Back Button & Title
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            GoRouter.of(context).pop();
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
                        SizedBox(width: 20.w),
                        Text(
                          'Calendar',
                          style: Theme.of(context).textTheme.displayMedium,
                        )
                      ],
                    ),
                    SizedBox(height: 20.h),

                    Container(
                      key: const ValueKey('calendar'),
                      decoration: BoxDecoration(
                        border:
                            Border.all(color: kgrey.withOpacity(0.2), width: 1),
                        borderRadius: kBorderRadius15,
                      ),
                      child: const Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 2, vertical: 10),
                        child: Padding(
                          padding: EdgeInsets.all(8.0),
                          child: CalendarWidget(todayHighlightColor: kyellow),
                        ),
                      ),
                    ),

                    adjustHieght(10.h),

                    // TabBar
                    TabBar(
                      controller: _tabController,
                      overlayColor: WidgetStateProperty.all(knill),
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      unselectedLabelColor: kGreyNormal,
                      labelColor: kneon,
                      labelStyle: Theme.of(context).textTheme.displaySmall,
                      dividerColor: kGreyNormal.withOpacity(0.2),
                      tabs: const [
                        Tab(child: Text('Leaves')),
                        Tab(child: Text('Holidays')),
                      ],
                    ),

                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.7,
                      child: TabBarView(
                        controller: _tabController,
                        physics: const BouncingScrollPhysics(),
                        children: [
                          // Leaves Tab Content
                          Obx(
                            () {
                              if (leavesController
                                  .isFetchingLeaveRequests.value) {
                                return ListView.separated(
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: 10,
                                  separatorBuilder: (context, index) =>
                                      adjustHieght(5),
                                  itemBuilder: (context, index) =>
                                      ShimmerLoaderTile(
                                          height: 70.h, width: double.infinity),
                                );
                              }
                              if (leavesController.leavesrequests.isEmpty) {
                                return ErrorRefreshIndicator(
                                  image: emptyNodata2,
                                  physics: const NeverScrollableScrollPhysics(),
                                  onRefresh: () {
                                    Get.find<HolidayController>()
                                        .getHolidayInDateRange(
                                            start:
                                                leavesController.fromDateView,
                                            end: leavesController.endDateView);
                                    leavesController.getAllLeaveInDateRange(
                                        fromDate:
                                            DateTimeFormater.dateTimeFormat(
                                                leavesController.fromDateView),
                                        toDate: DateTimeFormater.dateTimeFormat(
                                            leavesController.endDateView),
                                        limit: 30);
                                  },
                                  errorMessage: 'No leaves found',
                                );
                              }
                              return ListView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 2),
                                itemCount:
                                    leavesController.leavesrequests.length,
                                itemBuilder: (context, index) {
                                  final data =
                                      leavesController.leavesrequests[index];
                                  final bool dateRange = data.fromDate != null;
                                  return FadeInRight(
                                    child: Card(
                                      elevation: 0,
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 8),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12)),
                                      child: ListTile(
                                        leading: const Icon(Icons.cabin,
                                            color: kneon),
                                        title: Text(
                                          '${data.leaveCategory}',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall,
                                        ),
                                        subtitle: Text(
                                          dateRange
                                              ? '${data.fromDate} to ${data.toDate}'
                                              : data.customDates
                                                  .toString()
                                                  .replaceFirst('[', '')
                                                  .replaceFirst(']', ''),
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall,
                                        ),
                                        trailing: Text(
                                          (data.status ?? '')
                                              .capitalizeFirstChar(),
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(
                                                  color:
                                                      data.status == 'approved'
                                                          ? kgreen
                                                          : data.status ==
                                                                  'rejected'
                                                              ? kDarkRed
                                                              : kyellow),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),

                          Obx(
                            () {
                              if (holidayController.isFetchingHolidays.value) {
                                return ListView.separated(
                                  itemCount: 10,
                                  physics: const NeverScrollableScrollPhysics(),
                                  separatorBuilder: (context, index) =>
                                      adjustHieght(5),
                                  itemBuilder: (context, index) =>
                                      ShimmerLoaderTile(
                                          height: 70.h, width: double.infinity),
                                );
                              }
                              if (holidayController.sortedHolidays.isEmpty) {
                                return ErrorRefreshIndicator(
                                  image: emptyNodata2,
                                  physics: const NeverScrollableScrollPhysics(),
                                  onRefresh: () {
                                    Get.find<HolidayController>()
                                        .getHolidayInDateRange(
                                            start:
                                                leavesController.fromDateView,
                                            end: leavesController.endDateView);
                                  },
                                  errorMessage: 'No holiday found',
                                );
                              }
                              return ListView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                padding: const EdgeInsets.all(10),
                                itemCount:
                                    holidayController.sortedHolidays.length,
                                itemBuilder: (context, index) {
                                  final data =
                                      holidayController.sortedHolidays[index];
                                  return FadeInLeft(
                                    child: Card(
                                      elevation: 0,
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 8),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12)),
                                      child: ListTile(
                                        leading: const Icon(Icons.beach_access,
                                            color: kneon),
                                        title: Text(
                                          'Holiday - ${data.date}',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall,
                                        ),
                                        subtitle: Text(
                                          (data.label ?? [])
                                              .toString()
                                              .replaceFirst('[', '')
                                              .replaceFirst(']', ''),
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium
                                              ?.copyWith(color: kDarkRed),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),
                  ],
                ),
                Positioned(
                  bottom: 10,
                  right: 10,
                  child: ScrollToTopButton(
                    fromAttendence: true,
                    scrollController: _scrollController,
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
