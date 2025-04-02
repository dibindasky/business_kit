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
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
          child: Stack(
            children: [
              SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => context.pop(),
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
                      decoration: BoxDecoration(
                        border:
                            Border.all(color: kgrey.withOpacity(0.2), width: 1),
                        borderRadius: kBorderRadius15,
                      ),
                      child: const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: CalendarWidget(todayHighlightColor: kyellow),
                      ),
                    ),
                    SizedBox(height: 10.h),
                    TabBar(
                      controller: _tabController,
                      overlayColor: WidgetStateProperty.all(knill),
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      unselectedLabelColor: kGreyNormal,
                      labelColor: kneon,
                      labelStyle: Theme.of(context).textTheme.displaySmall,
                      dividerColor: kGreyNormal.withOpacity(0.2),
                      tabs: const [
                        Tab(child: Text('Leaves')),
                        Tab(child: Text('Holidays')),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    SizedBox(
                      height: 400.h,
                      child: TabBarView(
                        controller: _tabController,
                        children: [
                          Obx(() => _buildLeavesTab(leavesController)),
                          Obx(() => _buildHolidaysTab(holidayController)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 10.h,
                right: 10.w,
                child: ScrollToTopButton(
                  fromAttendence: true,
                  scrollController: _scrollController,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLeavesTab(LeaveController leavesController) {
    if (leavesController.isFetchingLeaveRequests.value) {
      return _buildShimmerLoader();
    }
    if (leavesController.leavesrequests.isEmpty) {
      return ErrorRefreshIndicator(
        image: emptyNodata2,
        onRefresh: () => leavesController.getAllLeaveInDateRange(
          fromDate:
              DateTimeFormater.dateTimeFormat(leavesController.fromDateView),
          toDate: DateTimeFormater.dateTimeFormat(leavesController.endDateView),
          limit: 30,
        ),
        errorMessage: 'No leaves found',
      );
    }
    return _buildLeavesList(leavesController);
  }

  Widget _buildLeavesList(LeaveController leavesController) {
    return ListView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
      itemCount: leavesController.leavesrequests.length,
      itemBuilder: (context, index) {
        final data = leavesController.leavesrequests[index];
        return FadeInRight(
          child: Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: const Icon(Icons.cabin, color: kneon),
              title: Text('${data.leaveCategory}',
                  style: Theme.of(context).textTheme.displaySmall),
              subtitle: Text(
                data.fromDate != null
                    ? '${data.fromDate} to ${data.toDate}'
                    : data.customDates.toString(),
                style: Theme.of(context).textTheme.displaySmall,
              ),
              trailing: Text(
                data.status?.capitalizeFirstChar() ?? '',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: data.status == 'approved'
                          ? kgreen
                          : data.status == 'rejected'
                              ? kDarkRed
                              : kyellow,
                    ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHolidaysTab(HolidayController holidayController) {
    if (holidayController.isFetchingHolidays.value) {
      return _buildShimmerLoader();
    }
    if (holidayController.sortedHolidays.isEmpty) {
      return ErrorRefreshIndicator(
        image: emptyNodata2,
        onRefresh: holidayController.getHolidayInDateRange,
        errorMessage: 'No holiday found',
      );
    }
    return _buildHolidaysList(holidayController);
  }

  Widget _buildHolidaysList(HolidayController holidayController) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: holidayController.sortedHolidays.length,
      itemBuilder: (context, index) {
        final data = holidayController.sortedHolidays[index];
        return FadeInLeft(
          child: Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: const Icon(
                Icons.beach_access,
                color: kneon,
              ),
              title: Text(
                'Holiday - ${data.date}',
                style: Theme.of(context).textTheme.displaySmall,
              ),
              subtitle: Text(
                data.description ?? '',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontSize: 10.sp,
                      color: kGreyNormal,
                    ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildShimmerLoader() => ListView.separated(
        shrinkWrap: true,
        itemCount: 10,
        separatorBuilder: (_, __) => SizedBox(height: 5.h),
        itemBuilder: (_, __) =>
            ShimmerLoaderTile(height: 70.h, width: double.infinity),
      );
}
